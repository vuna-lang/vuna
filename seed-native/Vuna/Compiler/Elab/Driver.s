.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii ","
.Llit_1:
  .quad 1
  .ascii "="
.Llit_2:
  .quad 7
  .ascii "_member"
.Llit_3:
  .quad 6
  .ascii "Array "
.Llit_4:
  .quad 33
  .ascii "Array element is not a basic type"
.Llit_5:
  .quad 13
  .ascii "array-element"
.Llit_6:
  .quad 5
  .ascii "Array"
.Llit_7:
  .quad 29
  .ascii "Array needs one type argument"
.Llit_8:
  .quad 15
  .ascii "non-global type"
.Llit_9:
  .quad 10
  .ascii "non-global"
.Llit_10:
  .quad 14
  .ascii "non-basic type"
.Llit_11:
  .quad 9
  .ascii "non-basic"
.Llit_12:
  .quad 19
  .ascii "too many parameters"
.Llit_13:
  .quad 18
  .ascii "implicit parameter"
.Llit_14:
  .quad 3
  .ascii "eff"
.Llit_15:
  .quad 5
  .ascii "other"
.Llit_16:
  .quad 6
  .ascii " body="
.Llit_17:
  .quad 6
  .ascii " (in `"
.Llit_18:
  .quad 2
  .ascii "`)"
.Llit_19:
  .quad 0
  .ascii ""
.Llit_20:
  .quad 13
  .ascii "vuna.def.elab"
.Llit_21:
  .quad 14
  .ascii "vuna.elab.post"
.Llit_22:
  .quad 25
  .ascii "Vuna.Compiler.Elab.Driver"
.Llit_23:
  .quad 4
  .ascii "FUN "
.Llit_24:
  .quad 4
  .ascii "DEF "
.Llit_25:
  .quad 10
  .ascii "vuna_seal_"
.Llit_26:
  .quad 21
  .ascii "vuna.elab.collectsigs"
.Llit_27:
  .quad 15
  .ascii "vuna.elab.datas"
.Llit_28:
  .quad 17
  .ascii "vuna.elab.classes"
.Llit_29:
  .quad 19
  .ascii "vuna.elab.instheads"
.Llit_30:
  .quad 14
  .ascii "vuna.elab.sigs"
.Llit_31:
  .quad 17
  .ascii "vuna.elab.defined"
.Llit_32:
  .quad 16
  .ascii "vuna.elab.bodies"
.Llit_33:
  .quad 20
  .ascii "vuna.elab.instbodies"
.Llit_34:
  .quad 15
  .ascii "instbodies-done"
.Llit_35:
  .quad 16
  .ascii "vuna.elab.rezonk"
.Llit_36:
  .quad 17
  .ascii "vuna.elab.dictfix"
.Llit_37:
  .quad 13
  .ascii "inst-index=ok"
.Llit_38:
  .quad 19
  .ascii "inst-index=MISMATCH"
.Llit_39:
  .quad 14
  .ascii "bodies-done g="
.Llit_40:
  .quad 6
  .ascii " sols="
.Llit_41:
  .quad 6
  .ascii " defs="
.Llit_42:
  .quad 7
  .ascii " metas="
.Llit_43:
  .quad 8
  .ascii " dgoals="
.Llit_44:
  .quad 7
  .ascii " datas="
.Llit_45:
  .quad 7
  .ascii " insts="
.Llit_46:
  .quad 9
  .ascii " classes="
.Llit_47:
  .quad 10
  .ascii " counters="
.Llit_48:
  .quad 14
  .ascii "sigs-elab-done"
.Llit_49:
  .quad 14
  .ascii "instheads-done"
.Llit_50:
  .quad 12
  .ascii "classes-done"
.Llit_51:
  .quad 10
  .ascii "datas-done"
.Llit_52:
  .quad 16
  .ascii "collectSigs-done"
.Llit_53:
  .quad 1
  .ascii "x"
.Llit_54:
  .quad 4
  .ascii "show"
.Llit_55:
  .quad 4
  .ascii "main"
.Llit_56:
  .quad 14
  .ascii "instance head "
.Llit_57:
  .quad 21
  .ascii " does not match goal "
.Llit_58:
  .quad 7
  .ascii "created"
.Llit_59:
  .quad 25
  .ascii "metavariable created here"
.Llit_60:
  .quad 4
  .ascii "goal"
.Llit_61:
  .quad 6
  .ascii "goal: "
.Llit_62:
  .quad 11
  .ascii " with goal "
.Llit_63:
  .quad 1
  .ascii "?"
.Llit_64:
  .quad 15
  .ascii "vuna.elab.extra"
.Llit_65:
  .quad 19
  .ascii "vuna.elab.main.show"
.Llit_66:
  .quad 15
  .ascii "vuna.elab.usage"
.Llit_67:
  .quad 9
  .ascii "vuna.term"
.Llit_68:
  .quad 16
  .ascii "termination-done"
.Llit_69:
  .quad 14
  .ascii "extradefs-done"
.Llit_70:
  .quad 14
  .ascii "vuna.elab.tail"
.Llit_71:
  .quad 17
  .ascii "vuna.elab.prepare"
.Llit_72:
  .quad 18
  .ascii "vuna.elab.deriving"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_countNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_countNames:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-48]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L3
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-72], 0
  jne .L5
  .L3x:
  mov rax, 0
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L4:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-24], rax
  jmp .L0
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L7
  .L1x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L8
  .L7:
  call rt_trap_impossible
  .L8:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters_lam10
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters_lam10:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Interp_3c3051b2959760c5_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Core_x46_interp
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Show_80a6a2355a295350_Vuna_x36_46_x36_Core_x36_46_x36_Int]
  call vuna_Interp_3c3051b2959760c5_a
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Core_x46_interp
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters_lam11
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters_lam11:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, [rip + rt_caf_Ord_e1b91898e9633cdf_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46__x60_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters_lam10_1]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters_lam11_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_countNames
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Sort_x46_sortBy
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_splitMemberCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_splitMemberCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L13
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_splitMemberCtx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isMemberConstraintExpr
  test rax, rax
  je .L15
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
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
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L16
  .L15:
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L16:
  jmp .L14
  .L13:
  cmp qword ptr [rbp-32], 0
  jne .L17
  .L13x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_memberSugarExpr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_memberSugarExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L20
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L22
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L24
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L26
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
  jne .L28
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L30
  mov rdi, [rbp-88]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effMemberFamilyName]
  call rt_str_eq
  test rax, rax
  je .L32
  mov rax, [rbp-88]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effNamedName]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-120]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-272]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-352], rdx
  mov rax, [rbp-184]
  mov qword ptr [rbp-360], rax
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
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-408], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-240]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L33
  .L32:
  mov rax, [rbp-24]
  .L33:
  jmp .L31
  .L30:
  mov rax, [rbp-24]
  .L31:
  jmp .L29
  .L28:
  mov rax, [rbp-24]
  .L29:
  jmp .L27
  .L26:
  mov rax, [rbp-24]
  .L27:
  jmp .L25
  .L24:
  mov rax, [rbp-24]
  .L25:
  jmp .L23
  .L22:
  mov rax, [rbp-24]
  .L23:
  jmp .L21
  .L20:
  mov rax, [rbp-24]
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms_lam38
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms_lam38:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms_lam37
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms_lam37:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-56], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms_lam38]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L34:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L35
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_memberSugarExpr
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_checkType
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms_lam37]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L35:
  cmp qword ptr [rbp-64], 0
  jne .L39
  .L35x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L40
  .L39:
  call rt_trap_impossible
  .L40:
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sigMemberName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sigMemberName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L41:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_prependSigMembers
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_prependSigMembers:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L42:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L43
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sigMemberName
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_prependSigMembers
  mov qword ptr [rbp-136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L44
  .L43:
  cmp qword ptr [rbp-48], 0
  jne .L45
  .L43x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L44:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_insertSigMembersRev
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_insertSigMembersRev:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r12, rdx
  mov rbx, rcx
  .L47:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L48
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sigMemberName
  mov qword ptr [rbp-88], rax
  mov r11, rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, r11
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinder
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-24], rax
  sub r12, 1
  jmp .L47
  .L48:
  cmp qword ptr [rbp-56], 0
  jne .L50
  .L48x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L49:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_insertSigMembers
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_insertSigMembers:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L52:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L53
  mov rax, [rbp-16]
  jmp .L54
  .L53:
  mov rax, [rbp-32]
  test rax, rax
  jg .L55
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_prependSigMembers
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_insertSigMembersRev
  .L54:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam62
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam62:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_insertSigDicts]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_leadingImplicitCount
  mov qword ptr [rbp-96], rax
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_leadingImplicitCount
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_insertSigMembers
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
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
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam61
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam61:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabMemberConstraintDoms
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam62]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam60
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam60:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_elabConstraintDomains
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam61]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L57:
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L58
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L59
  .L58:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_splitMemberCtx
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_leadingImplicitCtx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_constraintPartsOf
  mov qword ptr [rbp-144], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders_lam60]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo_lam67
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo_lam67:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-56], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsi, 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkTerm
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, rax
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo_lam66
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo_lam66:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-72], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r8, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigDictBinders
  mov qword ptr [rbp-104], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo_lam67]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L64
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_checkType
  mov qword ptr [rbp-120], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo_lam66]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L64:
  cmp qword ptr [rbp-56], 0
  jne .L68
  .L64x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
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
  jmp .L69
  .L68:
  call rt_trap_impossible
  .L69:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L70:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsTableOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSetGlobalsComplete
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigsGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_declaredDictBindersGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_declaredDictBindersGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L71:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L72
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  test rax, rax
  je .L74
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictDomain
  test rax, rax
  je .L76
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L77
  .L76:
  mov rax, [rbp-40]
  .L77:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-136]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxBindValue
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-40], rax
  jmp .L71
  .L74:
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L72:
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L73:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_declaredDictBinders
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_declaredDictBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_declaredDictBindersGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictDomMatches
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictDomMatches:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L79:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_conv
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L80
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L81
  .L80:
  cmp qword ptr [rbp-88], 1
  jne .L82
  .L80x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L83
  .L82:
  call rt_trap_impossible
  .L83:
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_firstMatchDictBinder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_firstMatchDictBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L84:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L85
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictDomMatches
  test rax, rax
  je .L87
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  jmp .L88
  .L87:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L84
  .L88:
  jmp .L86
  .L85:
  cmp qword ptr [rbp-48], 0
  jne .L89
  .L85x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  call rt_trap_impossible
  .L90:
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_solveDeclaredDictGoalsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_solveDeclaredDictGoalsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L91:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L92
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L94
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L91
  .L94:
  cmp qword ptr [rbp-168], 0
  jne .L96
  .L94x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_firstMatchDictBinder
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L98
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L91
  .L98:
  cmp qword ptr [rbp-216], 1
  jne .L100
  .L98x:
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, 1
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rax, 1
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, [rbp-328]
  mov rcx, [rbp-336]
  mov r8, [rbp-344]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_solveMeta
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 0
  jne .L102
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-504], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  jmp .L91
  .L102:
  cmp qword ptr [rbp-432], 1
  jne .L104
  .L102x:
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L91
  .L104:
  call rt_trap_impossible
  .L105:
  .L103:
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L99:
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  jmp .L93
  .L92:
  cmp qword ptr [rbp-64], 0
  jne .L106
  .L92x:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPending
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  jmp .L107
  .L106:
  call rt_trap_impossible
  .L107:
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_applyDeclaredDictSubsts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_applyDeclaredDictSubsts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L108:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L109
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVar
  mov qword ptr [rbp-24], rax
  jmp .L108
  .L109:
  cmp qword ptr [rbp-40], 0
  jne .L111
  .L109x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L110:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_solveDeclaredDictGoals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_solveDeclaredDictGoals:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L113:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L114
  mov rax, [rbp-32]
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L115
  .L114:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_declaredDictBinders
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L116
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L117
  .L116:
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_solveDeclaredDictGoalsGo
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_applyDeclaredDictSubsts
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L117:
  .L115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesTblGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesTblGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L119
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L121
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-80]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L123
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  jmp .L124
  .L123:
  cmp qword ptr [rbp-120], 0
  jne .L125
  .L123x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L126
  .L125:
  call rt_trap_impossible
  .L126:
  .L124:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-232]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-24], rax
  jmp .L118
  .L121:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L118
  .L119:
  cmp qword ptr [rbp-40], 0
  jne .L127
  .L119x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L128
  .L127:
  call rt_trap_impossible
  .L128:
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesTblOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesTblOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesTblGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesOfTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesOfTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L130:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L131
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  jmp .L132
  .L131:
  cmp qword ptr [rbp-88], 0
  jne .L133
  .L131x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_clausesFor
  .L133:
  call rt_trap_impossible
  .L134:
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_defAlreadyDone
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_defAlreadyDone:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L135:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L136
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L137
  .L136:
  cmp qword ptr [rbp-72], 0
  jne .L138
  .L136x:
  mov rax, 0
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L137:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkAllDefinedGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkAllDefinedGo:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L141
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
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-88]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L143
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-88]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L145
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L145:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L140
  .L143:
  cmp qword ptr [rbp-128], 0
  jne .L147
  .L143x:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-88]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L149
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-88]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L151
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L140
  .L151:
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 63
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan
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
  .L152:
  jmp .L150
  .L149:
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 63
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
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L150:
  jmp .L148
  .L147:
  call rt_trap_impossible
  .L148:
  .L144:
  jmp .L142
  .L141:
  cmp qword ptr [rbp-56], 0
  jne .L153
  .L141x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L154
  .L153:
  call rt_trap_impossible
  .L154:
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_funNamesTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_funNamesTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L155:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_dfunNames
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_ofNames
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpanPairs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpanPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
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
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L156:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L157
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
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L159
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpanPairs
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
  jmp .L160
  .L159:
  cmp qword ptr [rbp-64], 2
  jne .L161
  .L159x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpanPairs
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L162
  .L161:
  cmp qword ptr [rbp-64], 0
  jne .L163
  .L161x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov rdx, [rbp-56]
  mov rax, [rdx+72]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+80]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L156
  .L163:
  cmp qword ptr [rbp-64], 3
  jne .L165
  .L163x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L156
  .L165:
  cmp qword ptr [rbp-64], 4
  jne .L167
  .L165x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L156
  .L167:
  cmp qword ptr [rbp-64], 5
  jne .L169
  .L167x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+56]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L156
  .L169:
  cmp qword ptr [rbp-64], 6
  jne .L171
  .L169x:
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L156
  .L171:
  cmp qword ptr [rbp-64], 7
  jne .L173
  .L171x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L156
  .L173:
  call rt_trap_impossible
  .L174:
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L162:
  .L160:
  jmp .L158
  .L157:
  cmp qword ptr [rbp-32], 0
  jne .L175
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L176
  .L175:
  call rt_trap_impossible
  .L176:
  .L158:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpansTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpansTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L177:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpanPairs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkAllDefined
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkAllDefined:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L178:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_funNamesTbl
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_axiomSpansTbl
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkAllDefinedGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternArrayElem
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternArrayElem:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L179:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L180
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L182
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isFfiScalarName
  test rax, rax
  je .L184
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L185
  .L184:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-144]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L185:
  jmp .L183
  .L182:
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L183:
  jmp .L181
  .L180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L181:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L186:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L187
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L189
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isFfiScalarName
  test rax, rax
  je .L191
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L192
  .L191:
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L193
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L195
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L197
  mov rdi, [rbp-16]
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternArrayElem
  .L197:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-192]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L195:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-232]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L196:
  jmp .L194
  .L193:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-272]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L194:
  .L192:
  jmp .L190
  .L189:
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-312]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L190:
  jmp .L188
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-352], rdx
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-352]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L188:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue_lam206
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue_lam206:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L199:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L200
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L202
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L202:
  mov rax, [rbp-72]
  test rax, rax
  je .L204
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L204:
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternDomain
  mov qword ptr [rbp-184], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue_lam206]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L200:
  test rbx, rbx
  jg .L207
  .L200x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L207:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternDomain
  .L201:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternTy:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L209:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 64
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternValue
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasHasFieldDecls
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasHasFieldDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L211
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
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 6
  jne .L213
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-72]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_hasFieldClassName]
  call rt_str_eq
  test rax, rax
  je .L215
  mov rax, 1
  jmp .L216
  .L215:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L210
  .L216:
  jmp .L214
  .L213:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L210
  .L214:
  jmp .L212
  .L211:
  cmp qword ptr [rbp-32], 0
  jne .L217
  .L211x:
  mov rax, 0
  jmp .L218
  .L217:
  call rt_trap_impossible
  .L218:
  .L212:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_shortRecordMetas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_shortRecordMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L219:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L220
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
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_baseNameOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L222
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_shortRecordMetas
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L223
  .L222:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L219
  .L223:
  jmp .L221
  .L220:
  cmp qword ptr [rbp-32], 0
  jne .L224
  .L220x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  .L221:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasFieldInstancesOfDecls
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasFieldInstancesOfDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L226:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Records_x46_recordsOfDecls
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_shortRecordMetas
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Records_x46_recordHasFieldInstances
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasExplicitHasFieldInstance
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasExplicitHasFieldInstance:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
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
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L227:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L228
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
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 7
  jne .L230
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 14
  jne .L232
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L232:
  cmp qword ptr [rbp-112], 13
  jne .L234
  .L232x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L234:
  cmp qword ptr [rbp-112], 12
  jne .L236
  .L234x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L236:
  cmp qword ptr [rbp-112], 11
  jne .L238
  .L236x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L238:
  cmp qword ptr [rbp-112], 10
  jne .L240
  .L238x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L240:
  cmp qword ptr [rbp-112], 9
  jne .L242
  .L240x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L242:
  cmp qword ptr [rbp-112], 8
  jne .L244
  .L242x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L244:
  cmp qword ptr [rbp-112], 7
  jne .L246
  .L244x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L246:
  cmp qword ptr [rbp-112], 6
  jne .L248
  .L246x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L248:
  cmp qword ptr [rbp-112], 5
  jne .L250
  .L248x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov rax, [rdx+32]
  mov rdx, [rbp-104]
  mov rax, [rdx+40]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+48]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L250:
  cmp qword ptr [rbp-112], 4
  jne .L252
  .L250x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-376]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L254
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-416]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_hasFieldClassName]
  call rt_str_eq
  test rax, rax
  je .L256
  mov rax, 1
  jmp .L257
  .L256:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L257:
  jmp .L255
  .L254:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L255:
  jmp .L253
  .L252:
  cmp qword ptr [rbp-112], 3
  jne .L258
  .L252x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L258:
  cmp qword ptr [rbp-112], 2
  jne .L260
  .L258x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L260:
  cmp qword ptr [rbp-112], 1
  jne .L262
  .L260x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L262:
  cmp qword ptr [rbp-112], 0
  jne .L264
  .L262x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-488]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_hasFieldClassName]
  call rt_str_eq
  test rax, rax
  je .L266
  mov rax, 1
  jmp .L267
  .L266:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L267:
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L263:
  .L261:
  .L259:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  .L233:
  jmp .L231
  .L230:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L227
  .L231:
  jmp .L229
  .L228:
  cmp qword ptr [rbp-32], 0
  jne .L268
  .L228x:
  mov rax, 0
  jmp .L269
  .L268:
  call rt_trap_impossible
  .L269:
  .L229:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_maybeAddHasFieldInstances
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_maybeAddHasFieldInstances:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L270:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasExplicitHasFieldInstance
  test rax, rax
  je .L271
  mov rax, [rbp-24]
  jmp .L272
  .L271:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_hasFieldGetFieldName]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalLookup
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L273
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasFieldInstancesOfDecls
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L273:
  cmp qword ptr [rbp-40], 0
  jne .L275
  .L273x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasHasFieldDecls
  test rax, rax
  je .L277
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_hasFieldInstancesOfDecls
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L277:
  mov rax, [rbp-24]
  .L278:
  jmp .L276
  .L275:
  call rt_trap_impossible
  .L276:
  .L274:
  .L272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findDefByName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findDefByName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L279:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L280
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L282
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L283
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L279
  .L283:
  jmp .L281
  .L280:
  cmp qword ptr [rbp-40], 0
  jne .L284
  .L280x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L285
  .L284:
  call rt_trap_impossible
  .L285:
  .L281:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainActionOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainActionOf:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L286:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 6
  jne .L287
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L289
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 2
  jne .L291
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effTypeName]
  call rt_str_eq
  test rax, rax
  je .L293
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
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
  mov rax, rdx
  jmp .L294
  .L293:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L294:
  jmp .L292
  .L291:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L292:
  jmp .L290
  .L289:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L290:
  jmp .L288
  .L287:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_isBuiltinHostLabel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_isBuiltinHostLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L295:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L296
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L298
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBuiltinEffectTag
  .L298:
  mov rax, 0
  .L299:
  jmp .L297
  .L296:
  mov rax, 0
  .L297:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_builtinHostLabelOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_builtinHostLabelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L300:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L301
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L303
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effNamedName]
  call rt_str_eq
  test rax, rax
  je .L305
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L307
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L309
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L310
  .L309:
  lea rax, [rip + rt_zero_ctor]
  .L310:
  jmp .L308
  .L307:
  lea rax, [rip + rt_zero_ctor]
  .L308:
  jmp .L306
  .L305:
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L306:
  jmp .L304
  .L303:
  lea rax, [rip + rt_zero_ctor]
  .L304:
  jmp .L302
  .L301:
  lea rax, [rip + rt_zero_ctor]
  .L302:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_isBuiltinHostRowValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_isBuiltinHostRowValue:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L311:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 6
  jne .L312
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L314
  mov rax, 1
  jmp .L315
  .L314:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L316
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L318
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L320
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_builtinHostLabelOf
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L322
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_isBuiltinHostLabel
  test rax, rax
  je .L324
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rax
  jmp .L311
  .L324:
  mov rax, 0
  .L325:
  jmp .L323
  .L322:
  cmp qword ptr [rbp-128], 0
  jne .L326
  .L322x:
  mov rax, 0
  jmp .L327
  .L326:
  call rt_trap_impossible
  .L327:
  .L323:
  jmp .L321
  .L320:
  mov rax, 0
  .L321:
  jmp .L319
  .L318:
  mov rax, 0
  .L319:
  jmp .L317
  .L316:
  mov rax, 0
  .L317:
  .L315:
  jmp .L313
  .L312:
  mov rax, 0
  .L313:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainEntryRowCheck
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainEntryRowCheck:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L328:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 6
  jne .L329
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 6
  jne .L331
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 2
  jne .L333
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effTypeName]
  call rt_str_eq
  test rax, rax
  je .L335
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-216], rax
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_rowNonDefaultHostEntries
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_isNilRowValue
  test rax, rax
  je .L337
  mov rax, 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L338
  .L337:
  mov rax, [rbp-224]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L339
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_joinEffectLabels
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 113
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_joinEffectLabels
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-304]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L339:
  cmp qword ptr [rbp-256], 0
  jne .L341
  .L339x:
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_isBuiltinHostRowValue
  test rax, rax
  je .L343
  mov rax, 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L344
  .L343:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_rowEffectLabels
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L345
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  call vuna_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_List_a
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov rdx, rax
  call vuna_Vuna_x46_Core_x46__x61__x61_
  test rax, rax
  je .L347
  mov rax, 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L348
  .L347:
  mov rax, [rbp-32]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_joinEffectLabels
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 79
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-424], rdx
  mov rdi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Term_x46_Impl_x46_joinEffectLabels
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-424]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L348:
  jmp .L346
  .L345:
  cmp qword ptr [rbp-344], 0
  jne .L349
  .L345x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 79
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-464]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L349:
  call rt_trap_impossible
  .L350:
  .L346:
  .L344:
  jmp .L342
  .L341:
  call rt_trap_impossible
  .L342:
  .L340:
  .L338:
  jmp .L336
  .L335:
  mov rax, 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L336:
  jmp .L334
  .L333:
  mov rax, 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L334:
  jmp .L332
  .L331:
  mov rax, 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L332:
  jmp .L330
  .L329:
  mov rax, 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L330:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowBuiltinTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowBuiltinTy:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L351:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L352
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L354
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L356
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intTypeName]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natTypeName]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_boolTypeName]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_floatTypeName]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L356:
  mov rax, 0
  .L357:
  jmp .L355
  .L354:
  mov rax, 0
  .L355:
  jmp .L353
  .L352:
  mov rax, 0
  .L353:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainHasParams
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainHasParams:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L358:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L359
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rax, 1
  jmp .L360
  .L359:
  mov rax, 0
  .L360:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainArityErr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainArityErr:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L361:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 81
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_matchedBodies_lam363
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_matchedBodies_lam363:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L364
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
  jmp .L365
  .L364:
  cmp qword ptr [rbp-32], 0
  jne .L366
  lea rax, [rip + rt_zero_ctor]
  jmp .L367
  .L366:
  call rt_trap_impossible
  .L367:
  .L365:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_matchedBodies
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_matchedBodies:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L362:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_matchedBodies_lam363_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowMissing
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowMissing:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L368:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictFixRoundLimit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictFixRoundLimit:
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFixGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFixGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L369:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoals
  mov qword ptr [rbp-40], rax
  test rbx, rbx
  jg .L370
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L371
  .L370:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L372
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  jmp .L369
  .L372:
  mov rax, [rbp-40]
  .L373:
  .L371:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFix
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFix:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L374:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L375
  mov rax, [rbp-24]
  jmp .L376
  .L375:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictFixRoundLimit]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFixGo
  .L376:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L377:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 15
  jne .L378
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L380
  mov rax, 1
  jmp .L381x
  .L380:
  mov rdi, rbx
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  .L381:
  test rax, rax
  je .L382
  .L381x:
  mov rax, 1
  jmp .L383
  .L382:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L383:
  jmp .L379
  .L378:
  cmp qword ptr [rbp-40], 14
  jne .L384
  .L378x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L385
  .L384:
  cmp qword ptr [rbp-40], 16
  jne .L386
  .L384x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L387
  .L386:
  cmp qword ptr [rbp-40], 13
  jne .L388
  .L386x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L389
  .L388:
  cmp qword ptr [rbp-40], 18
  jne .L390
  .L388x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L391
  .L390:
  cmp qword ptr [rbp-40], 12
  jne .L392
  .L390x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L393
  .L392:
  cmp qword ptr [rbp-40], 9
  jne .L394
  .L392x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, rbx
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L396
  mov rax, 1
  jmp .L397
  .L396:
  mov rdi, rbx
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyAltHasMeta
  .L397:
  jmp .L395
  .L394:
  cmp qword ptr [rbp-40], 11
  jne .L398
  .L394x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, rbx
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L400
  mov rax, 1
  jmp .L401
  .L400:
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L401:
  jmp .L399
  .L398:
  cmp qword ptr [rbp-40], 10
  jne .L402
  .L398x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov rax, [rbp-168]
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L402:
  cmp qword ptr [rbp-40], 17
  jne .L404
  .L402x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasMeta
  .L404:
  cmp qword ptr [rbp-40], 8
  jne .L406
  .L404x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasMeta
  .L406:
  cmp qword ptr [rbp-40], 7
  jne .L408
  .L406x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasMeta
  .L408:
  cmp qword ptr [rbp-40], 6
  jne .L410
  .L408x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, rbx
  mov rsi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L412
  mov rax, 1
  jmp .L413
  .L412:
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L413:
  jmp .L411
  .L410:
  cmp qword ptr [rbp-40], 5
  jne .L414
  .L410x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L416
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, rbx
  mov rsi, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMetaMaybe
  test rax, rax
  je .L418
  mov rax, 1
  jmp .L419
  .L418:
  mov rdi, rbx
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMetaMaybe
  .L419:
  jmp .L417
  .L416:
  cmp qword ptr [rbp-336], 0
  jne .L420
  .L416x:
  mov rax, 0
  jmp .L421
  .L420:
  call rt_trap_impossible
  .L421:
  .L417:
  test rax, rax
  je .L422
  .L417x:
  mov rax, 1
  jmp .L423
  .L422:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L423:
  jmp .L415
  .L414:
  cmp qword ptr [rbp-40], 4
  jne .L424
  .L414x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-424], rax
  mov rdi, rbx
  mov rsi, [rbp-416]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L426
  mov rax, 1
  jmp .L427
  .L426:
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L427:
  jmp .L425
  .L424:
  cmp qword ptr [rbp-40], 3
  jne .L428
  .L424x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L429
  .L428:
  cmp qword ptr [rbp-40], 2
  jne .L430
  .L428x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L431
  .L430:
  cmp qword ptr [rbp-40], 0
  jne .L432
  .L430x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L433
  .L432:
  cmp qword ptr [rbp-40], 1
  jne .L434
  .L432x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  xor rax, rax
  mov r11, [rbp-472]
  cmp r11, rbx
  sete al
  jmp .L435
  .L434:
  call rt_trap_impossible
  .L435:
  .L433:
  .L431:
  .L429:
  .L425:
  .L415:
  .L411:
  .L409:
  .L407:
  .L405:
  .L403:
  .L399:
  .L395:
  .L393:
  .L391:
  .L389:
  .L387:
  .L385:
  .L379:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasMeta:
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
  .L436:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L437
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L439
  mov rax, 1
  jmp .L440
  .L439:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L436
  .L440:
  jmp .L438
  .L437:
  cmp qword ptr [rbp-40], 0
  jne .L441
  .L437x:
  mov rax, 0
  jmp .L442
  .L441:
  call rt_trap_impossible
  .L442:
  .L438:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyAltHasMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyAltHasMeta:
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
  .L443:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L444
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rbx
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-72], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L446
  mov rax, 1
  jmp .L447
  .L446:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L443
  .L447:
  jmp .L445
  .L444:
  cmp qword ptr [rbp-40], 0
  jne .L448
  .L444x:
  mov rax, 0
  jmp .L449
  .L448:
  call rt_trap_impossible
  .L449:
  .L445:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMetaMaybe
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMetaMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L450:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L451
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  .L451:
  cmp qword ptr [rbp-40], 0
  jne .L453
  .L451x:
  mov rax, 0
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L452:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findDefWithMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findDefWithMeta:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L455:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L456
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasMeta
  test rax, rax
  je .L458
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L459
  .L458:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L455
  .L459:
  jmp .L457
  .L456:
  cmp qword ptr [rbp-40], 0
  jne .L460
  .L456x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L461
  .L460:
  call rt_trap_impossible
  .L461:
  .L457:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_metaOwnerHint
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_metaOwnerHint:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L462:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefs
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findDefWithMeta
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L463
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  jmp .L464
  .L463:
  cmp qword ptr [rbp-56], 0
  jne .L465
  .L463x:
  lea rax, [rip + .Llit_19]
  jmp .L466
  .L465:
  call rt_trap_impossible
  .L466:
  .L464:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L467:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L468
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L470
  mov rax, 1
  jmp .L471x
  .L470:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  .L471:
  test rax, rax
  je .L472
  .L471x:
  mov rax, 1
  jmp .L473
  .L472:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L467
  .L473:
  jmp .L469
  .L468:
  cmp qword ptr [rbp-32], 14
  jne .L474
  .L468x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L475
  .L474:
  cmp qword ptr [rbp-32], 16
  jne .L476
  .L474x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L477
  .L476:
  cmp qword ptr [rbp-32], 13
  jne .L478
  .L476x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L479
  .L478:
  cmp qword ptr [rbp-32], 18
  jne .L480
  .L478x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L481
  .L480:
  cmp qword ptr [rbp-32], 12
  jne .L482
  .L480x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L483
  .L482:
  cmp qword ptr [rbp-32], 9
  jne .L484
  .L482x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L486
  mov rax, 1
  jmp .L487
  .L486:
  mov rdi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyAltHasAnyMeta
  .L487:
  jmp .L485
  .L484:
  cmp qword ptr [rbp-32], 11
  jne .L488
  .L484x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L490
  mov rax, 1
  jmp .L491
  .L490:
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], rax
  jmp .L467
  .L491:
  jmp .L489
  .L488:
  cmp qword ptr [rbp-32], 10
  jne .L492
  .L488x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov rax, [rbp-160]
  mov qword ptr [rbp-16], rax
  jmp .L467
  .L492:
  cmp qword ptr [rbp-32], 17
  jne .L494
  .L492x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasAnyMeta
  .L494:
  cmp qword ptr [rbp-32], 8
  jne .L496
  .L494x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasAnyMeta
  .L496:
  cmp qword ptr [rbp-32], 7
  jne .L498
  .L496x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasAnyMeta
  .L498:
  cmp qword ptr [rbp-32], 6
  jne .L500
  .L498x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L502
  mov rax, 1
  jmp .L503
  .L502:
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], rax
  jmp .L467
  .L503:
  jmp .L501
  .L500:
  cmp qword ptr [rbp-32], 5
  jne .L504
  .L500x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L506
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMetaMaybe
  test rax, rax
  je .L508
  mov rax, 1
  jmp .L509
  .L508:
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMetaMaybe
  .L509:
  jmp .L507
  .L506:
  cmp qword ptr [rbp-328], 0
  jne .L510
  .L506x:
  mov rax, 0
  jmp .L511
  .L510:
  call rt_trap_impossible
  .L511:
  .L507:
  test rax, rax
  je .L512
  .L507x:
  mov rax, 1
  jmp .L513
  .L512:
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-16], rax
  jmp .L467
  .L513:
  jmp .L505
  .L504:
  cmp qword ptr [rbp-32], 4
  jne .L514
  .L504x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L516
  mov rax, 1
  jmp .L517
  .L516:
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-16], rax
  jmp .L467
  .L517:
  jmp .L515
  .L514:
  cmp qword ptr [rbp-32], 3
  jne .L518
  .L514x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L519
  .L518:
  cmp qword ptr [rbp-32], 2
  jne .L520
  .L518x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L521
  .L520:
  cmp qword ptr [rbp-32], 0
  jne .L522
  .L520x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L523
  .L522:
  cmp qword ptr [rbp-32], 1
  jne .L524
  .L522x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L525
  .L524:
  call rt_trap_impossible
  .L525:
  .L523:
  .L521:
  .L519:
  .L515:
  .L505:
  .L501:
  .L499:
  .L497:
  .L495:
  .L493:
  .L489:
  .L485:
  .L483:
  .L481:
  .L479:
  .L477:
  .L475:
  .L469:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasAnyMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyArgHasAnyMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L526:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L527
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
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L529
  mov rax, 1
  jmp .L530
  .L529:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L526
  .L530:
  jmp .L528
  .L527:
  cmp qword ptr [rbp-32], 0
  jne .L531
  .L527x:
  mov rax, 0
  jmp .L532
  .L531:
  call rt_trap_impossible
  .L532:
  .L528:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyAltHasAnyMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_anyAltHasAnyMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L533:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L534
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L536
  mov rax, 1
  jmp .L537
  .L536:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L533
  .L537:
  jmp .L535
  .L534:
  cmp qword ptr [rbp-32], 0
  jne .L538
  .L534x:
  mov rax, 0
  jmp .L539
  .L538:
  call rt_trap_impossible
  .L539:
  .L535:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMetaMaybe
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMetaMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L540:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L541
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  .L541:
  cmp qword ptr [rbp-32], 0
  jne .L543
  .L541x:
  mov rax, 0
  jmp .L544
  .L543:
  call rt_trap_impossible
  .L544:
  .L542:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam548
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam548:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesOfTbl
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-112]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_elabFunDef
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam552
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam552:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_solveDeclaredDictGoals
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rcx, [rbp-24]
  mov r8, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_liftFreeDictGoals
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L553
  mov rdi, [rbp-144]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTerm
  jmp .L554
  .L553:
  mov rax, [rbp-136]
  .L554:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddDef
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam549
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam549:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, 3
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L550
  mov rax, 3
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_log_emit
  jmp .L551
  .L550:
  mov rax, 0
  .L551:
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam552]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L545:
  mov rax, 3
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L546
  mov rax, 3
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call rt_log_emit
  jmp .L547
  .L546:
  mov rax, 0
  .L547:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNextConstraintId
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam548]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsDefCheck
  mov qword ptr [rbp-168], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef_lam549]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L555:
  mov rax, [rbp-16]
  test rax, rax
  je .L556
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddError
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabBodies
  .L556:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  .L557:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabBodies
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabBodies:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1504
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L558:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L559
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 4
  jne .L561
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L563
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-112]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L565
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L565:
  cmp qword ptr [rbp-208], 1
  jne .L567
  .L565x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov r11, rbx
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-280], rax
  sub rsp, 8
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r9, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies
  add rsp, 16
  jmp .L568
  .L567:
  call rt_trap_impossible
  .L568:
  .L566:
  jmp .L564
  .L563:
  cmp qword ptr [rbp-152], 1
  jne .L569
  .L563x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_defAlreadyDone
  test rax, rax
  je .L571
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L571:
  mov rax, [rbp-80]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov rcx, [rbp-344]
  mov r8, [rbp-352]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabOneDef
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L573
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-400]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-408]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L573:
  cmp qword ptr [rbp-376], 1
  jne .L575
  .L573x:
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov r11, rbx
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-544], rax
  sub rsp, 8
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rcx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov r8, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov r9, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies
  add rsp, 16
  jmp .L576
  .L575:
  call rt_trap_impossible
  .L576:
  .L574:
  .L572:
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L564:
  jmp .L562
  .L561:
  cmp qword ptr [rbp-104], 1
  jne .L577
  .L561x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L579
  mov rax, 10
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-552]
  mov rax, [rax]
  mov qword ptr [rbp-600], rax
  mov rax, 10
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-616]
  mov rdx, rax
  call rt_str_substring
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRemoveDefTbl
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L579:
  mov rdi, [rbp-552]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 0
  jne .L581
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-680], rdx
  mov rax, [rbp-552]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-680]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-704], rax
  cmp qword ptr [rbp-704], 0
  jne .L583
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L583:
  cmp qword ptr [rbp-704], 1
  jne .L585
  .L583x:
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov r11, rbx
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-776], rax
  sub rsp, 8
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rcx, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov r8, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov r9, [rbp-768]
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies
  add rsp, 16
  jmp .L586
  .L585:
  call rt_trap_impossible
  .L586:
  .L584:
  jmp .L582
  .L581:
  cmp qword ptr [rbp-648], 1
  jne .L587
  .L581x:
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-824], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-840], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L587:
  call rt_trap_impossible
  .L588:
  .L582:
  .L580:
  jmp .L578
  .L577:
  cmp qword ptr [rbp-104], 2
  jne .L589
  .L577x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-864]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-904], rax
  cmp qword ptr [rbp-904], 0
  jne .L591
  mov rdi, [rbp-888]
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-936], rdx
  mov rax, [rbp-864]
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-912]
  mov rsi, [rbp-936]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  cmp qword ptr [rbp-960], 0
  jne .L593
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L593:
  cmp qword ptr [rbp-960], 1
  jne .L595
  .L593x:
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov r11, rbx
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1032], rax
  sub rsp, 8
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rcx, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov r8, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov r9, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies
  add rsp, 16
  jmp .L596
  .L595:
  call rt_trap_impossible
  .L596:
  .L594:
  jmp .L592
  .L591:
  cmp qword ptr [rbp-904], 1
  jne .L597
  .L591x:
  mov rdx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-888]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkExternTy
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 1
  jne .L599
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov r11, rbx
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1136], rax
  sub rsp, 8
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rcx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov r8, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov r9, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resumeBodies
  add rsp, 16
  jmp .L600
  .L599:
  cmp qword ptr [rbp-1072], 0
  jne .L601
  .L599x:
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-888]
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1192], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1152]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-1208], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L601:
  call rt_trap_impossible
  .L602:
  .L600:
  jmp .L598
  .L597:
  call rt_trap_impossible
  .L598:
  .L592:
  jmp .L590
  .L589:
  cmp qword ptr [rbp-104], 0
  jne .L603
  .L589x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rdx, [rbp-96]
  mov rax, [rdx+56]
  mov rdx, [rbp-96]
  mov rax, [rdx+64]
  mov rdx, [rbp-96]
  mov rax, [rdx+72]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+80]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L603:
  cmp qword ptr [rbp-104], 3
  jne .L605
  .L603x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L605:
  cmp qword ptr [rbp-104], 5
  jne .L607
  .L605x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+56]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L607:
  cmp qword ptr [rbp-104], 6
  jne .L609
  .L607x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L609:
  cmp qword ptr [rbp-104], 7
  jne .L611
  .L609x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L558
  .L611:
  call rt_trap_impossible
  .L612:
  .L610:
  .L608:
  .L606:
  .L604:
  .L590:
  .L578:
  .L562:
  jmp .L560
  .L559:
  cmp qword ptr [rbp-72], 0
  jne .L613
  .L559x:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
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
  jmp .L614
  .L613:
  call rt_trap_impossible
  .L614:
  .L560:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs_lam616
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs_lam616:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L617
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_termHasAnyMeta
  test rax, rax
  je .L619
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTerm
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L620
  .L619:
  mov rax, [rbp-24]
  .L620:
  jmp .L618
  .L617:
  cmp qword ptr [rbp-40], 0
  jne .L621
  mov rax, [rbp-24]
  jmp .L622
  .L621:
  call rt_trap_impossible
  .L622:
  .L618:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L615:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs_lam616]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam624
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam624:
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
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam628
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam628:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectDataDecls
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Data_x46_elabDatas
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam632
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam632:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectClassDecls
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_elabClasses
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam637
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam637:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_declSpan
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam636
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam636:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam637_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectInstDecls
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_checkInstanceHeads
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam641
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam641:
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
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabSigs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam645
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam645:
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
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_checkAllDefined
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam647
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam647:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabBodies
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam649
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam649:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFix
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam650
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam650:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam657
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam657:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-32]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_elabInstanceBodies
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam659
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam659:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_resolveDictGoalsFix
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam660
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam660:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam658
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam658:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-56], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam659]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsPure
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam660]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsPure
  mov qword ptr [rbp-136], rax
  mov rax, 2
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L661
  mov rax, 2
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, rax
  call rt_log_emit
  jmp .L662
  .L661:
  mov rax, 0
  .L662:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam648
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam648:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-72], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam649]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsPure
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam650]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsPure
  mov qword ptr [rbp-152], rax
  mov rax, 2
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L651
  mov rax, 2
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_40]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSols
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_41]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefs
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_42]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNext
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_43]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_44]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_45]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_46]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_47]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCounters
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_showCounters
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, rax
  call rt_log_emit
  jmp .L652
  .L651:
  mov rax, 0
  .L652:
  mov rax, 3
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L653
  mov rax, 3
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsAudit
  test rax, rax
  je .L655
  lea rax, [rip + .Llit_37]
  jmp .L656
  .L655:
  lea rax, [rip + .Llit_38]
  .L656:
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, rax
  call rt_log_emit
  jmp .L654
  .L653:
  mov rax, 0
  .L654:
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-424], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam657]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-448], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam658]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam646
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam646:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-72], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam647]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-104], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam648]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam642
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam642:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-72], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsTableOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSetGlobalsComplete
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_clausesTblOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutClausesTbl
  mov qword ptr [rbp-144], rax
  mov rax, 2
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L643
  mov rax, 2
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call rt_log_emit
  jmp .L644
  .L643:
  mov rax, 0
  .L644:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-200], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam645]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-224], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam646]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam638
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam638:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-72], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-80], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-104], rax
  mov rax, 2
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L639
  mov rax, 2
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call rt_log_emit
  jmp .L640
  .L639:
  mov rax, 0
  .L640:
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam641]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-184], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam642]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam633
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam633:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-64], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-128], rax
  mov rax, 2
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L634
  mov rax, 2
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call rt_log_emit
  jmp .L635
  .L634:
  mov rax, 0
  .L635:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-184], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam636]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-208], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam638]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam629
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam629:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-152], 0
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
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorTblOfDatas
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutCtorTbl
  mov qword ptr [rbp-104], rax
  mov rax, 2
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L630
  mov rax, 2
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call rt_log_emit
  jmp .L631
  .L630:
  mov rax, 0
  .L631:
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam632]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-184], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam633]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam625
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam625:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, 2
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L626
  mov rax, 2
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call rt_log_emit
  jmp .L627
  .L626:
  mov rax, 0
  .L627:
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-112], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam628]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam629]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L623:
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam624]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux_lam625]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShowGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShowGo:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L663:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_showClassName]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L664
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowMissing
  .L664:
  cmp qword ptr [rbp-80], 1
  jne .L666
  .L664x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjection
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx]
  mov rdx, [rbp-16]
  mov rcx, rax
  mov r8, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L668
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-264], rax
  mov rax, 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  mov rsi, [rbp-272]
  mov rdx, rax
  mov rdi, [rbp-264]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-312], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-352], rdx
  mov rax, [rbp-288]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-376], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-352]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-392], rdx
  mov rax, [rbp-248]
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-416], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-424], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-392]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-448], rax
  mov rax, 0
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-464], rax
  mov rax, 0
  mov qword ptr [rbp-472], rax
  mov rax, 0
  mov qword ptr [rbp-480], rax
  mov rax, 0
  mov qword ptr [rbp-488], rax
  mov rax, 0
  mov qword ptr [rbp-496], rax
  mov rax, 0
  mov qword ptr [rbp-504], rax
  mov rax, 0
  mov qword ptr [rbp-512], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-528], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-560], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-568], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-440]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-584], rdx
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-296]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-600], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mainShowDefName]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-616], rax
  mov rax, 0
  mov qword ptr [rbp-624], rax
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-640], rdx
  mov rax, [rbp-288]
  mov qword ptr [rbp-648], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-616]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-688], rdx
  mov rax, [rbp-600]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-720], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-608]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-736], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-760], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-744]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L669
  .L668:
  cmp qword ptr [rbp-224], 1
  jne .L670
  .L668x:
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowMissing
  .L670:
  call rt_trap_impossible
  .L671:
  .L669:
  jmp .L667
  .L666:
  call rt_trap_impossible
  .L667:
  .L665:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShowInner
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShowInner:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  .L672:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-144], rax
  mov rsi, [rbp-136]
  mov rdx, rax
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainShowBuiltinTy
  test rax, rax
  je .L673
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L674
  .L673:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-48]
  mov r8, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShowGo
  .L674:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShow_lam686
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShow_lam686:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShowInner
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShow
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShow:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L675:
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findDefByName
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L676
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L677
  .L676:
  cmp qword ptr [rbp-64], 1
  jne .L678
  .L676x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L680
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  jmp .L681
  .L680:
  cmp qword ptr [rbp-104], 0
  jne .L682
  .L680x:
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L683
  .L682:
  call rt_trap_impossible
  .L683:
  .L681:
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_matchedBodies
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainActionOf
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainHasParams
  test rax, rax
  je .L684
  mov rdi, [rbp-184]
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainArityErr
  .L684:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_mainEntryRowCheck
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShow_lam686]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L678:
  call rt_trap_impossible
  .L679:
  .L677:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_ctxDepthOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_ctxDepthOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L687:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findGoal:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L688:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L689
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L691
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L692
  .L691:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L688
  .L692:
  jmp .L690
  .L689:
  cmp qword ptr [rbp-40], 0
  jne .L693
  .L689x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L694
  .L693:
  call rt_trap_impossible
  .L694:
  .L690:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedFromRelevantGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedFromRelevantGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L695:
  test rbx, rbx
  jg .L696
  .L695x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L697
  .L696:
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L698
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L695
  .L698:
  cmp qword ptr [rbp-72], 0
  jne .L700
  .L698x:
  mov rdi, [rbp-56]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memMetaId
  test rax, rax
  je .L702
  mov rax, 1
  jmp .L703x
  .L702:
  mov rdi, [rbp-56]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findGoal
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Maybe_x46_isJust
  .L703:
  test rax, rax
  je .L704
  .L703x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L705
  .L704:
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L695
  .L705:
  jmp .L701
  .L700:
  call rt_trap_impossible
  .L701:
  .L699:
  .L697:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedFromRelevant
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedFromRelevant:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L706:
  mov rax, [rbp-24]
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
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
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedFromRelevantGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L707:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNext
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedFromRelevant
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_addDatasEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_addDatasEc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L708:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L709
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddData
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L708
  .L709:
  cmp qword ptr [rbp-40], 0
  jne .L711
  .L709x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L712
  .L711:
  call rt_trap_impossible
  .L712:
  .L710:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_addInstsEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_addInstsEc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L713:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L714
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddInst
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L713
  .L714:
  cmp qword ptr [rbp-40], 0
  jne .L716
  .L714x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L717
  .L716:
  call rt_trap_impossible
  .L717:
  .L715:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_addClassesEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_addClassesEc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L718:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L719
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddClass
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L718
  .L719:
  cmp qword ptr [rbp-40], 0
  jne .L721
  .L719x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L722
  .L721:
  call rt_trap_impossible
  .L722:
  .L720:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_candidateLe
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_candidateLe:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L723:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp rt_str_le
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_candidateLe
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_candidateLe:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_candidateLe
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sortCandidates
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sortCandidates:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L724:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_candidateLe_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Sort_x46_sortBy
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_instCandidate
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_instCandidate:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L725:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_57]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_takeWhileDictChar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_takeWhileDictChar:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L726:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L727
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 32
  jne .L729
  mov rax, 1
  jmp .L730x
  .L729:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 41
  sete al
  .L730:
  test rax, rax
  je .L731
  .L730x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L731:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L726
  .L727:
  cmp qword ptr [rbp-40], 0
  jne .L733
  .L727x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L733:
  call rt_trap_impossible
  .L734:
  .L728:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictFamilyOfShown
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictFamilyOfShown:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L735:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L736
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 40
  jne .L738
  mov rax, [rbp-56]
  jmp .L739
  .L738:
  mov rax, [rbp-24]
  .L739:
  jmp .L737
  .L736:
  cmp qword ptr [rbp-40], 0
  jne .L740
  .L736x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L741
  .L740:
  call rt_trap_impossible
  .L741:
  .L737:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_takeWhileDictChar
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_instCandidate
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_instCandidate:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_instCandidate
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictCandidatesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictCandidatesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L742:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictFamilyOfShown
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L743
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  jmp .L744
  .L743:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily
  .L744:
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_instCandidate_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L745
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L746
  .L745:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L746:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_sortCandidates
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L747:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_MetaSpans_x46_metaSpanOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L748
  mov rax, [rbp-32]
  jmp .L749
  .L748:
  cmp qword ptr [rbp-48], 1
  jne .L750
  .L748x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  .L750:
  call rt_trap_impossible
  .L751:
  .L749:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedMessage
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedMessage:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L752:
  mov qword ptr [rbp-32], rbx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals
  mov qword ptr [rbp-40], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_findGoal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L753
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L755
  lea rax, [rip + .Llit_63]
  jmp .L756
  .L755:
  lea rax, [rip + .Llit_63]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_concat
  .L756:
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_ctxDepthOf
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_62]
  mov rsi, rax
  mov rdi, [rbp-160]
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov rsi, [rbp-152]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 66
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-192]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated
  .L753:
  cmp qword ptr [rbp-56], 0
  jne .L757
  .L753x:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_metaOwnerHint
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov qword ptr [rbp-408], rbx
  mov rax, [rbp-384]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-432], rdx
  mov rax, [rbp-392]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  mov rax, [rbp-384]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 97
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  mov rax, [rbp-384]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-400]
  mov rsi, rbx
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated
  .L757:
  call rt_trap_impossible
  .L758:
  .L754:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam794
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam794:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L795
  mov rsi, [rbp-80]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L796
  .L795:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L796:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam799
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam799:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L800
  mov rsi, [rbp-80]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L801
  .L800:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L801:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam806
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam806:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Class_x46_extraDefsOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam808
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam808:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_rezonkDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam809
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam809:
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_synthMainShow
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam811
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam811:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam812
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam812:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L813
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L814
  .L813:
  cmp qword ptr [rbp-72], 0
  jne .L815
  mov rax, [rbp-24]
  jmp .L816
  .L815:
  call rt_trap_impossible
  .L816:
  .L814:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam819
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam819:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsage
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam821
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam821:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_checkTerminationGroups
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam822
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam822:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rax, 2
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L823
  mov rax, 2
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_log_emit
  jmp .L824
  .L823:
  mov rax, 0
  .L824:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSols
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNext
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDepthRuns
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecWarnings
  mov qword ptr [rbp-176], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam820
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam820:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Termination_x46_Input_x46_elabTermInput
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_67]
  mov qword ptr [rbp-96], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam821]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam822]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam810
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam810:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-216], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam811_1]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam812]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-168], rax
  mov rax, 2
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L817
  mov rax, 2
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, rax
  call rt_log_emit
  jmp .L818
  .L817:
  mov rax, 0
  .L818:
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam819]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-248], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam820]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam807
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam807:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam808]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsPure
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_65]
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam809]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-136], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam810]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L759:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoal
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L760
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoalSpan
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L762
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-192]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L762:
  cmp qword ptr [rbp-152], 0
  jne .L764
  .L762x:
  mov rax, [rbp-136]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L764:
  call rt_trap_impossible
  .L765:
  .L763:
  jmp .L761
  .L760:
  cmp qword ptr [rbp-128], 0
  jne .L766
  .L760x:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoal
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L768
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoalSpan
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L770
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rbp-256]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-312]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L770:
  cmp qword ptr [rbp-272], 0
  jne .L772
  .L770x:
  mov rax, [rbp-256]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  mov rax, [rbp-256]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L772:
  call rt_trap_impossible
  .L773:
  .L771:
  jmp .L769
  .L768:
  cmp qword ptr [rbp-248], 0
  jne .L774
  .L768x:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedMeta
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L776
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalExhausted
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L778
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-376]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L779
  .L778:
  cmp qword ptr [rbp-392], 0
  jne .L780
  .L778x:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoal
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L782
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_dictCandidatesOf
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalMeta
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 1
  jne .L784
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated_3]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L786
  mov rsi, [rbp-488]
  mov rdx, [rbp-496]
  mov rdi, [rbp-480]
  mov r11, [rdi]
  call r11
  jmp .L787
  .L786:
  mov rax, [rbp-496]
  push rax
  mov rax, [rbp-488]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-480]
  call rt_apply
  add rsp, 16
  .L787:
  jmp .L785
  .L784:
  cmp qword ptr [rbp-464], 0
  jne .L788
  .L784x:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_withMetaCreated_3]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L790
  mov rsi, [rbp-512]
  mov rdx, [rbp-520]
  mov rdi, [rbp-504]
  mov r11, [rdi]
  call r11
  jmp .L791
  .L790:
  mov rax, [rbp-520]
  push rax
  mov rax, [rbp-512]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-504]
  call rt_apply
  add rsp, 16
  .L791:
  jmp .L789
  .L788:
  call rt_trap_impossible
  .L789:
  .L785:
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalSpan
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 1
  jne .L792
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam794]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-568], rdx
  mov rax, [rbp-552]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-600], rdx
  mov rax, [rbp-440]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-600]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L792:
  cmp qword ptr [rbp-544], 0
  jne .L797
  .L792x:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-624], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam799]
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-632], rdx
  mov rax, [rbp-440]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  mov rax, [rbp-440]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L797:
  call rt_trap_impossible
  .L798:
  .L793:
  jmp .L783
  .L782:
  cmp qword ptr [rbp-432], 0
  jne .L802
  .L782x:
  mov rdi, [rbp-48]
  mov rsi, [rbp-376]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_unsolvedMessage
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L803
  .L802:
  call rt_trap_impossible
  .L803:
  .L783:
  jmp .L781
  .L780:
  call rt_trap_impossible
  .L781:
  .L779:
  jmp .L777
  .L776:
  cmp qword ptr [rbp-368], 0
  jne .L804
  .L776x:
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-696], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-704], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam806]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-720], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-728], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore_lam807]
  mov rdx, [rbp-728]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-720]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L804:
  call rt_trap_impossible
  .L805:
  .L777:
  jmp .L775
  .L774:
  call rt_trap_impossible
  .L775:
  .L769:
  jmp .L767
  .L766:
  call rt_trap_impossible
  .L767:
  .L761:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam828
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam828:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-120], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecErrors
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nonEmpty
  test rax, rax
  je .L829
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L830
  .L829:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L831
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L832
  .L831:
  cmp qword ptr [rbp-112], 0
  jne .L833
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L834
  .L833:
  call rt_trap_impossible
  .L834:
  .L832:
  .L830:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam827
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam827:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecEmpty]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeGlobals]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam828]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam826
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam826:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Derive_x46_expandDerivings
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam827]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L825:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeGlobals]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_maybeAddHasFieldInstances
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Records_x46_prepareDecls
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramErrors_lam826_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux_lam837
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux_lam837:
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
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_finishCore
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux_lam836
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux_lam836:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  lea rax, [rip + .Llit_70]
  mov qword ptr [rbp-40], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux_lam837]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L835:
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramCoreWithAux
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux_lam836]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWith
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWith:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L838:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWithAux
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam840
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam840:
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Records_x46_prepareDecls
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam842
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam842:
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Derive_x46_expandDerivings
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam843
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam843:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecEmpty]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeGlobals]
  mov rdx, rax
  mov rcx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramGoWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam841
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam841:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_72]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam842]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam843]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull
vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L839:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_preludeGlobals]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_maybeAddHasFieldInstances
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam840]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_CompilerObs_x46_obsCheck
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Driver_x46_elabProgramFull_lam841_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.section .note.GNU-stack,"",@progbits
