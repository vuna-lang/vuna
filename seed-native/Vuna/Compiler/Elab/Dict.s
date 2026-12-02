.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 12
  .ascii "member proof"
.Llit_2:
  .quad 29
  .ascii "malformed row in member proof"
.Llit_3:
  .quad 32
  .ascii "member proof target out of range"
.Llit_4:
  .quad 1
  .ascii "0"
.Llit_5:
  .quad 3
  .ascii "1-4"
.Llit_6:
  .quad 4
  .ascii "5-16"
.Llit_7:
  .quad 5
  .ascii "17-64"
.Llit_8:
  .quad 3
  .ascii "65+"
.Llit_9:
  .quad 2
  .ascii ", "
.Llit_10:
  .quad 16
  .ascii "Base.Class.Eq.Eq"
.Llit_11:
  .quad 18
  .ascii "Base.Class.Ord.Ord"
.Llit_12:
  .quad 18
  .ascii "Base.Class.Num.Num"
.Llit_13:
  .quad 2
  .ascii "=="
.Llit_14:
  .quad 2
  .ascii "eq"
.Llit_15:
  .quad 2
  .ascii "/="
.Llit_16:
  .quad 3
  .ascii "neq"
.Llit_17:
  .quad 1
  .ascii "<"
.Llit_18:
  .quad 2
  .ascii "lt"
.Llit_19:
  .quad 2
  .ascii "<="
.Llit_20:
  .quad 2
  .ascii "le"
.Llit_21:
  .quad 1
  .ascii ">"
.Llit_22:
  .quad 2
  .ascii "gt"
.Llit_23:
  .quad 2
  .ascii ">="
.Llit_24:
  .quad 2
  .ascii "ge"
.Llit_25:
  .quad 1
  .ascii "+"
.Llit_26:
  .quad 3
  .ascii "add"
.Llit_27:
  .quad 1
  .ascii "-"
.Llit_28:
  .quad 3
  .ascii "sub"
.Llit_29:
  .quad 1
  .ascii "*"
.Llit_30:
  .quad 3
  .ascii "mul"
.Llit_31:
  .quad 1
  .ascii "/"
.Llit_32:
  .quad 3
  .ascii "div"
.Llit_33:
  .quad 3
  .ascii "Int"
.Llit_34:
  .quad 3
  .ascii "int"
.Llit_35:
  .quad 6
  .ascii "String"
.Llit_36:
  .quad 3
  .ascii "str"
.Llit_37:
  .quad 5
  .ascii "Float"
.Llit_38:
  .quad 5
  .ascii "float"
.Llit_39:
  .quad 4
  .ascii "bool"
.Llit_40:
  .quad 3
  .ascii "bi_"
.Llit_41:
  .quad 1
  .ascii "_"
.Llit_42:
  .quad 2
  .ascii "&&"
.Llit_43:
  .quad 23
  .ascii "Vuna.Compiler.Elab.Dict"
.Llit_44:
  .quad 18
  .ascii "search-ambig: dom="
.Llit_45:
  .quad 7
  .ascii " cands="
.Llit_46:
  .quad 1
  .ascii ","
.Llit_47:
  .quad 12
  .ascii "search: dom="
.Llit_48:
  .quad 7
  .ascii " rigid="
.Llit_49:
  .quad 1
  .ascii "T"
.Llit_50:
  .quad 1
  .ascii "F"
.Llit_51:
  .quad 7
  .ascii " insts="
.Llit_52:
  .quad 16
  .ascii "elab.inst.search"
.Llit_53:
  .quad 15
  .ascii "inst-conv-err: "
.Llit_54:
  .quad 5
  .ascii " dom="
.Llit_55:
  .quad 4
  .ascii " hd="
.Llit_56:
  .quad 10
  .ascii "inst-try: "
.Llit_57:
  .quad 6
  .ascii " head="
.Llit_58:
  .quad 6
  .ascii " tele="
.Llit_59:
  .quad 14
  .ascii "row membership"
.Llit_60:
  .quad 15
  .ascii "effect instance"
.Llit_61:
  .quad 15
  .ascii "elab.dict.round"
.Llit_62:
  .quad 19
  .ascii "elab.dict.pending.b"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictFamily_lam1
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictFamily_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictFamily_lam1_1]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictValue:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L3
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L5
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictFamily
  .L5:
  mov rax, 0
  .L6:
  jmp .L4
  .L3:
  mov rax, 0
  .L4:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictValue
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instDepthBound
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instDepthBound:
  mov rax, 16
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L9
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L11
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L12
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L8
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-40], 0
  jne .L13
  .L9x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_famOfClass
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_famOfClass:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L15:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L16
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L17
  .L16:
  cmp qword ptr [rbp-56], 0
  jne .L18
  .L16x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L19
  .L18:
  call rt_trap_impossible
  .L19:
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyViaClassFam
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyViaClassFam:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L20:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L21
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_famOfClass
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L23
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L25
  mov rax, 1
  jmp .L26
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L20
  .L26:
  jmp .L24
  .L23:
  cmp qword ptr [rbp-80], 0
  jne .L27
  .L23x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L20
  .L27:
  call rt_trap_impossible
  .L28:
  .L24:
  jmp .L22
  .L21:
  cmp qword ptr [rbp-48], 0
  jne .L29
  .L21x:
  mov rax, 0
  jmp .L30
  .L29:
  call rt_trap_impossible
  .L30:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaAllowsFam
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaAllowsFam:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyViaClassFam
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_applyDataPis
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_applyDataPis:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L32:
  test rbx, rbx
  jg .L33
  .L32x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L34
  .L33:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L35
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L36
  .L35:
  cmp qword ptr [rbp-72], 1
  jne .L37
  .L35x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L39
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov rax, [rdx+32]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rdi, [rbp-152]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], rax
  jmp .L32
  .L39:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  .L40:
  jmp .L38
  .L37:
  call rt_trap_impossible
  .L38:
  .L36:
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaFieldType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaFieldType:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L41:
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-88]
  call rt_neq_int
  test rax, rax
  je .L42
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L43
  .L42:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-136]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_applyDataPis
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L44
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L46
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov rax, [rdx+16]
  mov rdx, [rbp-208]
  mov rax, [rdx+24]
  mov rdx, [rbp-208]
  mov rax, [rdx+32]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+40]
  mov rax, [rbp-248]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  jmp .L47
  .L46:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  .L47:
  jmp .L45
  .L44:
  cmp qword ptr [rbp-192], 0
  jne .L48
  .L44x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  jmp .L49
  .L48:
  call rt_trap_impossible
  .L49:
  .L45:
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperShape
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperShape:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L50:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedFamilySet
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L51
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L53
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  jmp .L54
  .L53:
  cmp qword ptr [rbp-72], 1
  jne .L55
  .L53x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-88]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaFieldType
  .L55:
  call rt_trap_impossible
  .L56:
  .L54:
  jmp .L52
  .L51:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L52:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperData
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperData:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L57:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L58
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  jmp .L59
  .L58:
  cmp qword ptr [rbp-72], 1
  jne .L60
  .L58x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaAllowsFam
  test rax, rax
  je .L62
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperShape
  .L62:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L63:
  jmp .L61
  .L60:
  call rt_trap_impossible
  .L61:
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L64:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 3
  jne .L65
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L67
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperData
  .L67:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L68:
  jmp .L66
  .L65:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyViaWrapper
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyViaWrapper:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L69:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L70
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L72
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L73
  .L72:
  cmp qword ptr [rbp-80], 0
  jne .L74
  .L72x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L69
  .L74:
  call rt_trap_impossible
  .L75:
  .L73:
  jmp .L71
  .L70:
  cmp qword ptr [rbp-48], 0
  jne .L76
  .L70x:
  mov rax, 0
  jmp .L77
  .L76:
  call rt_trap_impossible
  .L77:
  .L71:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaCandidateExists
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaCandidateExists:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L78:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L79
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L81
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyViaWrapper
  .L81:
  mov rax, 0
  .L82:
  jmp .L80
  .L79:
  mov rax, 0
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_replaceAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_replaceAt:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L83:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L84
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L86
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L87
  .L86:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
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
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_replaceAt
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  .L87:
  jmp .L85
  .L84:
  cmp qword ptr [rbp-48], 0
  jne .L88
  .L84x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L85:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specificInstances
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specificInstances:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L90:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L91
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInst
  test rax, rax
  je .L93
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L90
  .L93:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specificInstances
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  .L94:
  jmp .L92
  .L91:
  cmp qword ptr [rbp-32], 0
  jne .L95
  .L91x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_blanketInstances
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_blanketInstances:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L97:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L98
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInst
  test rax, rax
  je .L100
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_blanketInstances
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L101
  .L100:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L97
  .L101:
  jmp .L99
  .L98:
  cmp qword ptr [rbp-32], 0
  jne .L102
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L103
  .L102:
  call rt_trap_impossible
  .L103:
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkTerm
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_exhaustedInstance
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_exhaustedInstance:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L105:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 60
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookupGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookupGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L106:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L107
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isDictValue
  test rax, rax
  je .L109
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_conv
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L111
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-240], rax
  mov rax, 0
  mov qword ptr [rbp-248], rax
  mov rax, 0
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  mov rax, 0
  mov qword ptr [rbp-272], rax
  mov rax, 0
  mov qword ptr [rbp-280], rax
  mov rax, 0
  mov qword ptr [rbp-288], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L112
  .L111:
  cmp qword ptr [rbp-208], 1
  jne .L113
  .L111x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L106
  .L113:
  call rt_trap_impossible
  .L114:
  .L112:
  jmp .L110
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L106
  .L110:
  jmp .L108
  .L107:
  cmp qword ptr [rbp-64], 0
  jne .L115
  .L107x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  jmp .L116
  .L115:
  call rt_trap_impossible
  .L116:
  .L108:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookupExact
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookupExact:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L118
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  jmp .L119
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookupGo
  .L119:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L120:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookupExact
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L122
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L124
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  jmp .L125
  .L124:
  lea rax, [rip + .Llit_0]
  .L125:
  jmp .L123
  .L122:
  lea rax, [rip + .Llit_0]
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchCandidates
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchCandidates:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L126:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_str_eq
  test rax, rax
  je .L127
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  .L127:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_termTypeNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_termTypeNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L130
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L131
  .L130:
  lea rax, [rip + .Llit_0]
  .L131:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instHeadArgTypeName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instHeadArgTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L132:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L133
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L135
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_termTypeNameOf
  .L135:
  lea rax, [rip + .Llit_0]
  .L136:
  jmp .L134
  .L133:
  lea rax, [rip + .Llit_0]
  .L134:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hasSpecificInterpInstanceGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hasSpecificInterpInstanceGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L137:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L138
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInst
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L140
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instHeadArgTypeName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  jmp .L141
  .L140:
  mov rax, 0
  .L141:
  test rax, rax
  je .L142
  .L141x:
  mov rax, 1
  jmp .L143
  .L142:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L137
  .L143:
  jmp .L139
  .L138:
  cmp qword ptr [rbp-40], 0
  jne .L144
  .L138x:
  mov rax, 0
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L139:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hasSpecificInterpInstance
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hasSpecificInterpInstance:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L146:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_interpTypeName]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hasSpecificInterpInstanceGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMonoInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMonoInst:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+24]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L148
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+32]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L150
  mov rax, 1
  jmp .L151
  .L150:
  mov rax, 0
  .L151:
  jmp .L149
  .L148:
  mov rax, 0
  .L149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allInstancesMono
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allInstancesMono:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L152:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L153
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMonoInst
  test rax, rax
  je .L155
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L152
  .L155:
  mov rax, 0
  .L156:
  jmp .L154
  .L153:
  cmp qword ptr [rbp-32], 0
  jne .L157
  .L153x:
  mov rax, 1
  jmp .L158
  .L157:
  call rt_trap_impossible
  .L158:
  .L154:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocMetaAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocMetaAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L159:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L160
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_MetaSpans_x46_newMetaAt
  .L160:
  cmp qword ptr [rbp-48], 0
  jne .L162
  .L160x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_newMeta
  .L162:
  call rt_trap_impossible
  .L163:
  .L161:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_termMetaId
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_termMetaId:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L164:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L165
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L166
  .L165:
  mov rax, 0
  .L166:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocTeleMetas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocTeleMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L167:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L168
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocMetaAt
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocTeleMetas
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_termMetaId
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L169
  .L168:
  cmp qword ptr [rbp-56], 0
  jne .L170
  .L168x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L171
  .L170:
  call rt_trap_impossible
  .L171:
  .L169:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveTeleMetas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveTeleMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L172:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L173
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L175
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L176
  .L175:
  cmp qword ptr [rbp-88], 1
  jne .L177
  .L175x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveTeleMetas
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L179
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L180
  .L179:
  cmp qword ptr [rbp-120], 1
  jne .L181
  .L179x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L182
  .L181:
  call rt_trap_impossible
  .L182:
  .L180:
  jmp .L178
  .L177:
  call rt_trap_impossible
  .L178:
  .L176:
  jmp .L174
  .L173:
  cmp qword ptr [rbp-40], 0
  jne .L183
  .L173x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L174:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instOutOfFuelDiag
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instOutOfFuelDiag:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L185:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 60
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcCode
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberDomName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberDomName:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effMemberFamilyName]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hereCtorName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hereCtorName:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effMemberHereCtor]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_thereCtorName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_thereCtorName:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effMemberThereCtor]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rax, rdi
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
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberDomName]
  call rt_str_eq
  test rax, rax
  je .L191
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L193
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L195
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L197
  mov rax, 1
  jmp .L198
  .L197:
  mov rax, 0
  .L198:
  jmp .L196
  .L195:
  mov rax, 0
  .L196:
  jmp .L194
  .L193:
  mov rax, 0
  .L194:
  jmp .L192
  .L191:
  mov rax, 0
  .L192:
  jmp .L190
  .L189:
  mov rax, 0
  .L190:
  jmp .L188
  .L187:
  mov rax, 0
  .L188:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberSpine
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L199:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L200
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L202
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberDomName]
  call rt_str_eq
  test rax, rax
  je .L204
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L206
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L208
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L209
  .L208:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  .L209:
  jmp .L207
  .L206:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  .L207:
  jmp .L205
  .L204:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  .L205:
  jmp .L203
  .L202:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  .L203:
  jmp .L201
  .L200:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  .L201:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorValue:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L210:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L211
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  jmp .L212
  .L211:
  cmp qword ptr [rbp-48], 0
  jne .L213
  .L211x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 6
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L212:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProbe
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProbe:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L215:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L216
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L217
  .L216:
  cmp qword ptr [rbp-56], 1
  jne .L218
  .L216x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L219
  .L218:
  call rt_trap_impossible
  .L219:
  .L217:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberNameText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberNameText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L220:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 10
  jne .L221
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L222
  .L221:
  mov rdi, 6
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
  .L222:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L223:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L224
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandIdx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandIdx:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L226:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L227
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  jmp .L228
  .L227:
  call rt_trap_impossible
  .L228:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandText:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L229:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L230
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L232
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effNamedName]
  call rt_str_eq
  test rax, rax
  je .L234
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L236
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberNameText
  .L236:
  mov rdi, 6
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
  .L234:
  mov rdi, 6
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
  .L235:
  jmp .L233
  .L232:
  mov rdi, 6
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
  .L233:
  jmp .L231
  .L230:
  mov rdi, 6
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
  .L231:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelScan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelScan:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rbx, [rbp+48]
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  .L238:
  test r13, r13
  jg .L239
  .L238x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L240
  .L239:
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 6
  jne .L241
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L243
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-120], rax
  mov rax, 1
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L244
  .L243:
  mov rdi, [rbp-104]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L245
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L247
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L249
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-32]
  mov rsi, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue
  test rax, rax
  je .L251
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L252
  .L251:
  mov rdi, [rbp-40]
  mov rsi, r12
  mov rdx, [rbp-48]
  mov rcx, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProbe
  test rax, rax
  je .L253
  mov rdi, [rbp-40]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandText
  mov qword ptr [rbp-248], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  jmp .L254
  .L253:
  mov rax, [rbp-72]
  .L254:
  mov qword ptr [rbp-296], rax
  sub r13, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-56], rax
  add rbx, 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-72], rax
  jmp .L238
  .L252:
  jmp .L250
  .L249:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  .L250:
  jmp .L248
  .L247:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  .L248:
  jmp .L246
  .L245:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  .L246:
  .L244:
  jmp .L242
  .L241:
  cmp qword ptr [rbp-96], 3
  jne .L255
  .L241x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-336], rax
  mov rax, 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L256
  .L255:
  cmp qword ptr [rbp-96], 0
  jne .L257
  .L255x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  jmp .L258
  .L257:
  cmp qword ptr [rbp-96], 1
  jne .L259
  .L257x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  jmp .L260
  .L259:
  cmp qword ptr [rbp-96], 2
  jne .L261
  .L259x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  jmp .L262
  .L261:
  cmp qword ptr [rbp-96], 4
  jne .L263
  .L261x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  jmp .L264
  .L263:
  cmp qword ptr [rbp-96], 5
  jne .L265
  .L263x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  jmp .L266
  .L265:
  cmp qword ptr [rbp-96], 7
  jne .L267
  .L265x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  jmp .L268
  .L267:
  cmp qword ptr [rbp-96], 8
  jne .L269
  .L267x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  jmp .L270
  .L269:
  cmp qword ptr [rbp-96], 9
  jne .L271
  .L269x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  jmp .L272
  .L271:
  cmp qword ptr [rbp-96], 10
  jne .L273
  .L271x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  jmp .L274
  .L273:
  cmp qword ptr [rbp-96], 11
  jne .L275
  .L273x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  jmp .L276
  .L275:
  cmp qword ptr [rbp-96], 12
  jne .L277
  .L275x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  jmp .L278
  .L277:
  cmp qword ptr [rbp-96], 13
  jne .L279
  .L277x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  jmp .L280
  .L279:
  call rt_trap_impossible
  .L280:
  .L278:
  .L276:
  .L274:
  .L272:
  .L270:
  .L268:
  .L266:
  .L264:
  .L262:
  .L260:
  .L258:
  .L256:
  .L242:
  .L240:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel_lam294
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel_lam294:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_hereCtorName]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorValue
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel_lam295
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel_lam295:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_thereCtorName]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorValue
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L281:
  mov rax, [rbp-16]
  test rax, rax
  jg .L282
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L282:
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L284
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L286
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L288
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L290
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  test rax, rax
  jg .L292
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
  mov qword ptr [rbp-176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel_lam294]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L292:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r9, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel
  mov qword ptr [rbp-248], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel_lam295]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-264]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L290:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-272]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L291:
  jmp .L289
  .L288:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L289:
  jmp .L287
  .L286:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-288]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L287:
  jmp .L285
  .L284:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L285:
  .L283:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookupRowLabel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookupRowLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L296:
  mov rax, [rbp-16]
  test rax, rax
  jg .L297
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 2
  mov rax, [rbp-56]
  jmp .L298
  .L297:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-72], rax
  mov rax, 64
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelScan
  add rsp, 16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L299
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L301
  mov rax, [rbp-200]
  test rax, rax
  je .L303
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  jmp .L304
  .L303:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 2
  mov rax, [rbp-232]
  .L304:
  jmp .L302
  .L301:
  cmp qword ptr [rbp-216], 1
  jne .L305
  .L301x:
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-208]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L307
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandIdx
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, [rbp-288]
  mov rcx, [rbp-296]
  mov r8, [rbp-304]
  mov r9, [rbp-312]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L309
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 2
  mov rax, [rbp-352]
  jmp .L310
  .L309:
  cmp qword ptr [rbp-336], 0
  jne .L311
  .L309x:
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  jmp .L308
  .L307:
  mov rdi, [rbp-72]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue
  test rax, rax
  je .L313
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandName_1]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-424]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 3
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  jmp .L314
  .L313:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_labelCandIdx
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov rdx, [rbp-464]
  mov rcx, [rbp-472]
  mov r8, [rbp-480]
  mov r9, [rbp-488]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberProofAtLabel
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L315
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 2
  mov rax, [rbp-528]
  jmp .L316
  .L315:
  cmp qword ptr [rbp-512], 0
  jne .L317
  .L315x:
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-584]
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L316:
  .L314:
  .L308:
  jmp .L306
  .L305:
  call rt_trap_impossible
  .L306:
  .L302:
  jmp .L300
  .L299:
  cmp qword ptr [rbp-168], 0
  jne .L319
  .L299x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 2
  mov rax, [rbp-592]
  jmp .L320
  .L319:
  call rt_trap_impossible
  .L320:
  .L300:
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L321:
  mov rax, [rbp-16]
  test rax, rax
  jg .L322
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  jmp .L323
  .L322:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberSpine
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L324
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookupRowLabel
  .L324:
  cmp qword ptr [rbp-72], 0
  jne .L326
  .L324x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  jmp .L327
  .L326:
  call rt_trap_impossible
  .L327:
  .L325:
  .L323:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberProofUnifyGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberProofUnifyGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L328:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L329
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L331
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L332
  .L331:
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L332:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnvAt
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-184]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L333
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-288], rax
  mov rax, 0
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, 0
  mov qword ptr [rbp-320], rax
  mov rax, 0
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  jmp .L334
  .L333:
  cmp qword ptr [rbp-256], 1
  jne .L335
  .L333x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L328
  .L335:
  call rt_trap_impossible
  .L336:
  .L334:
  jmp .L330
  .L329:
  cmp qword ptr [rbp-64], 0
  jne .L337
  .L329x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  jmp .L338
  .L337:
  call rt_trap_impossible
  .L338:
  .L330:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberProofUnify
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberProofUnify:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L339:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberProofUnifyGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveRowMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveRowMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L340:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-88]
  mov r9, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_solveMeta
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L341
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  jmp .L342
  .L341:
  cmp qword ptr [rbp-112], 1
  jne .L343
  .L341x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  jmp .L344
  .L343:
  call rt_trap_impossible
  .L344:
  .L342:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_pendingBucket
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_pendingBucket:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L345:
  mov rax, [rbp-16]
  test rax, rax
  jg .L346
  lea rax, [rip + .Llit_4]
  jmp .L347
  .L346:
  mov rax, [rbp-16]
  cmp rax, 4
  jg .L348
  lea rax, [rip + .Llit_5]
  jmp .L349
  .L348:
  mov rax, [rbp-16]
  cmp rax, 16
  jg .L350
  lea rax, [rip + .Llit_6]
  jmp .L351
  .L350:
  mov rax, [rbp-16]
  cmp rax, 64
  jg .L352
  lea rax, [rip + .Llit_7]
  jmp .L353
  .L352:
  lea rax, [rip + .Llit_8]
  .L353:
  .L351:
  .L349:
  .L347:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo_lam359
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo_lam359:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo_lam360
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo_lam360:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 2
  mov rax, [rbp-24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L354:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L355
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L357
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo_lam359_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo_lam360_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L358
  .L357:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L354
  .L358:
  jmp .L356
  .L355:
  cmp qword ptr [rbp-40], 0
  jne .L361
  .L355x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L362
  .L361:
  call rt_trap_impossible
  .L362:
  .L356:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInst:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L363:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInstGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L364:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L365
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigs
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L366
  .L365:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L366:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfGlobal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L367:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfInst
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L368
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L369
  .L368:
  cmp qword ptr [rbp-40], 0
  jne .L370
  .L368x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L372
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigs
  .L372:
  cmp qword ptr [rbp-96], 0
  jne .L374
  .L372x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L375
  .L374:
  call rt_trap_impossible
  .L375:
  .L373:
  jmp .L371
  .L370:
  call rt_trap_impossible
  .L371:
  .L369:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_renderDictTermAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_renderDictTermAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L376:
  test r12, r12
  jg .L377
  .L376x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L378
  .L377:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L379
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L381
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rbx
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_renderDictTermAt
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L383
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  jmp .L384
  .L383:
  cmp qword ptr [rbp-192], 0
  jne .L385
  .L383x:
  mov rdi, rbx
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  jmp .L386
  .L385:
  call rt_trap_impossible
  .L386:
  .L384:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L387
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov rax, [rbp-232]
  jmp .L388
  .L387:
  cmp qword ptr [rbp-224], 0
  jne .L389
  .L387x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 2
  mov rax, [rbp-248]
  jmp .L390
  .L389:
  call rt_trap_impossible
  .L390:
  .L388:
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L391
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  jmp .L392
  .L391:
  cmp qword ptr [rbp-272], 0
  jne .L393
  .L391x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  jmp .L394
  .L393:
  call rt_trap_impossible
  .L394:
  .L392:
  mov qword ptr [rbp-304], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 6
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-360], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-40], rax
  jmp .L376
  .L381:
  cmp qword ptr [rbp-112], 0
  jne .L395
  .L381x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  jmp .L396
  .L395:
  call rt_trap_impossible
  .L396:
  .L382:
  jmp .L380
  .L379:
  cmp qword ptr [rbp-72], 0
  jne .L397
  .L379x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 3
  jne .L399
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L401
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 2
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfGlobal
  mov qword ptr [rbp-496], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-24], rax
  jmp .L376
  .L401:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  .L402:
  jmp .L400
  .L399:
  mov rdi, [rbp-24]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 3
  jne .L403
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 1
  jne .L405
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 2
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-560]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_piRigsOfGlobal
  mov qword ptr [rbp-616], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-24], rax
  jmp .L376
  .L405:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  .L406:
  jmp .L404
  .L403:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 0
  mov rax, [rbp-640]
  .L404:
  .L400:
  jmp .L398
  .L397:
  call rt_trap_impossible
  .L398:
  .L380:
  .L378:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictTermOfValueAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictTermOfValueAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L407:
  mov rax, 64
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_renderDictTermAt
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam413
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam413:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermAlt
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam416
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam416:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam419
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam419:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam422
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam422:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo:
  push rbp
  mov rbp, rsp
  sub rsp, 1280
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L408:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 15
  jne .L409
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 15
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L410
  .L409:
  cmp qword ptr [rbp-48], 9
  jne .L411
  .L409x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam413]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 9
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  jmp .L412
  .L411:
  cmp qword ptr [rbp-48], 17
  jne .L414
  .L411x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam416]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 17
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L415
  .L414:
  cmp qword ptr [rbp-48], 8
  jne .L417
  .L414x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam419]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 8
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  jmp .L418
  .L417:
  cmp qword ptr [rbp-48], 7
  jne .L420
  .L417x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo_lam422]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 7
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  jmp .L421
  .L420:
  cmp qword ptr [rbp-48], 6
  jne .L423
  .L420x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 6
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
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
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  jmp .L424
  .L423:
  cmp qword ptr [rbp-48], 5
  jne .L425
  .L423x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 1
  jne .L427
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-664]
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 0
  jne .L429
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  jmp .L430
  .L429:
  cmp qword ptr [rbp-696], 1
  jne .L431
  .L429x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  jmp .L432
  .L431:
  call rt_trap_impossible
  .L432:
  .L430:
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 0
  jne .L433
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-784]
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  jmp .L434
  .L433:
  cmp qword ptr [rbp-776], 1
  jne .L435
  .L433x:
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  jmp .L436
  .L435:
  call rt_trap_impossible
  .L436:
  .L434:
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-904]
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  jmp .L428
  .L427:
  cmp qword ptr [rbp-624], 0
  jne .L437
  .L427x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-912]
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  jmp .L438
  .L437:
  call rt_trap_impossible
  .L438:
  .L428:
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-984], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-992]
  mov qword ptr [rdx], 5
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  jmp .L426
  .L425:
  cmp qword ptr [rbp-48], 4
  jne .L439
  .L425x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rsi, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rsi, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-1120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rdx], 4
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  jmp .L440
  .L439:
  cmp qword ptr [rbp-48], 1
  jne .L441
  .L439x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1144]
  mov rsi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1168], rax
  cmp qword ptr [rbp-1168], 0
  jne .L443
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L444
  .L443:
  cmp qword ptr [rbp-1168], 1
  jne .L445
  .L443x:
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rsi, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictTermOfValueAt
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1216], rax
  cmp qword ptr [rbp-1216], 1
  jne .L447
  mov rdx, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1232]
  mov rsi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasFreeTermVar
  test rax, rax
  je .L449
  mov rax, 1
  jmp .L450x
  .L449:
  mov rdi, [rbp-1224]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasNegativeVar
  .L450:
  test rax, rax
  je .L451
  .L450x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L452
  .L451:
  mov rax, [rbp-1224]
  .L452:
  jmp .L448
  .L447:
  cmp qword ptr [rbp-1216], 0
  jne .L453
  .L447x:
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1272]
  mov rsi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasFreeTermVar
  test rax, rax
  je .L455
  mov rax, 1
  jmp .L456x
  .L455:
  mov rdi, [rbp-1264]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasNegativeVar
  .L456:
  test rax, rax
  je .L457
  .L456x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L458
  .L457:
  mov rax, [rbp-1264]
  .L458:
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L448:
  jmp .L446
  .L445:
  call rt_trap_impossible
  .L446:
  .L444:
  jmp .L442
  .L441:
  mov rax, [rbp-32]
  .L442:
  .L440:
  .L426:
  .L424:
  .L421:
  .L418:
  .L415:
  .L412:
  .L410:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermAlt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L459:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_nat_to_int
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  call rt_add
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L460:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_substDictTermGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinRestInstNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinRestInstNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L461:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L462
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinRestInstNames
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L463
  .L462:
  cmp qword ptr [rbp-32], 0
  jne .L464
  .L462x:
  lea rax, [rip + .Llit_0]
  jmp .L465
  .L464:
  call rt_trap_impossible
  .L465:
  .L463:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinInstNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinInstNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L466:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L467
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinRestInstNames
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L467:
  cmp qword ptr [rbp-32], 0
  jne .L469
  .L467x:
  lea rax, [rip + .Llit_0]
  jmp .L470
  .L469:
  call rt_trap_impossible
  .L470:
  .L468:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorParamKindsFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorParamKindsFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  .L471:
  test r12, r12
  jg .L472
  .L471x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L472:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L474
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  test rax, rax
  je .L476
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  add rbx, 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L471
  .L476:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L474:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L475:
  .L473:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorParamKinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorParamKinds:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L478:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorParamKindsFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictFamilyNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictFamilyNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L479:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L480
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L482
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  jmp .L483
  .L482:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  .L483:
  jmp .L481
  .L480:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L481:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgKinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgKinds:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L484:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictFamilyNameOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L485
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L486
  .L485:
  cmp qword ptr [rbp-40], 1
  jne .L487
  .L485x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L489
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  jmp .L490
  .L489:
  cmp qword ptr [rbp-88], 1
  jne .L491
  .L489x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L493
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  jmp .L494
  .L493:
  cmp qword ptr [rbp-120], 1
  jne .L495
  .L493x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorParamKinds
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  jmp .L496
  .L495:
  call rt_trap_impossible
  .L496:
  .L494:
  jmp .L492
  .L491:
  call rt_trap_impossible
  .L492:
  .L490:
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L486:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgKind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgKind:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L497:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgKinds
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L498
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L500
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  jmp .L501
  .L500:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  .L501:
  jmp .L499
  .L498:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  .L499:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_neutralHeadOrSelf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_neutralHeadOrSelf:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L502:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L503
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L505
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L507
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 3
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  jmp .L508
  .L507:
  mov rax, [rbp-16]
  .L508:
  jmp .L506
  .L505:
  mov rax, [rbp-16]
  .L506:
  jmp .L504
  .L503:
  mov rax, [rbp-16]
  .L504:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_argHeadMatchesKind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_argHeadMatchesKind:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L509:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_neutralHeadOrSelf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L510
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L512
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L514
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeHeadLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L516
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L518
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L519
  .L518:
  cmp qword ptr [rbp-240], 1
  jne .L520
  .L518x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L521
  .L520:
  call rt_trap_impossible
  .L521:
  .L519:
  jmp .L517
  .L516:
  cmp qword ptr [rbp-144], 0
  jne .L522
  .L516x:
  mov rax, 1
  jmp .L523
  .L522:
  call rt_trap_impossible
  .L523:
  .L517:
  jmp .L515
  .L514:
  mov rax, 0
  .L515:
  jmp .L513
  .L512:
  mov rax, 0
  .L513:
  jmp .L511
  .L510:
  mov rax, 0
  .L511:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L524:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L525
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L527
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  jmp .L528
  .L527:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L528:
  jmp .L526
  .L525:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  .L526:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArg:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L529:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L530
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  jmp .L531
  .L530:
  cmp qword ptr [rbp-40], 0
  jne .L532
  .L530x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  jmp .L533
  .L532:
  call rt_trap_impossible
  .L533:
  .L531:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_missingInstance
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_missingInstance:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L534:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_interpTypeName]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  test rax, rax
  je .L535
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArg
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L537
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue
  jmp .L538
  .L537:
  cmp qword ptr [rbp-80], 0
  jne .L539
  .L537x:
  mov rax, [rbp-48]
  jmp .L540
  .L539:
  call rt_trap_impossible
  .L540:
  .L538:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 61
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L535:
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 59
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoalGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoalGo:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L541:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L542
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L544
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L541
  .L544:
  cmp qword ptr [rbp-144], 0
  jne .L546
  .L544x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily
  mov qword ptr [rbp-168], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_interpTypeName]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call rt_str_eq
  test rax, rax
  je .L548
  mov rdi, [rbp-16]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArg
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L550
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue
  jmp .L551
  .L550:
  cmp qword ptr [rbp-192], 0
  jne .L552
  .L550x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue
  jmp .L553
  .L552:
  call rt_trap_impossible
  .L553:
  .L551:
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jmp .L549
  .L548:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L541
  .L549:
  jmp .L547
  .L546:
  call rt_trap_impossible
  .L547:
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-40], 0
  jne .L554
  .L542x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L555
  .L554:
  call rt_trap_impossible
  .L555:
  .L543:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L556:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoalGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar:
  push rbx
  sub rsp, 8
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
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L557:
  test rbx, rbx
  jg .L558
  .L557x:
  mov rax, 0
  jmp .L559
  .L558:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L560
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L562
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L563
  .L562:
  cmp qword ptr [rbp-72], 1
  jne .L564
  .L562x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyValueHasRigidNVar
  .L564:
  call rt_trap_impossible
  .L565:
  .L563:
  jmp .L561
  .L560:
  cmp qword ptr [rbp-48], 6
  jne .L566
  .L560x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyValueHasRigidNVar
  .L566:
  cmp qword ptr [rbp-48], 5
  jne .L568
  .L566x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar
  test rax, rax
  je .L570
  mov rax, 1
  jmp .L571
  .L570:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-32], rax
  jmp .L557
  .L571:
  jmp .L569
  .L568:
  cmp qword ptr [rbp-48], 7
  jne .L572
  .L568x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-32], rax
  jmp .L557
  .L572:
  cmp qword ptr [rbp-48], 12
  jne .L574
  .L572x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar
  test rax, rax
  je .L576
  mov rax, 1
  jmp .L577x
  .L576:
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar
  .L577:
  test rax, rax
  je .L578
  .L577x:
  mov rax, 1
  jmp .L579
  .L578:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-32], rax
  jmp .L557
  .L579:
  jmp .L575
  .L574:
  cmp qword ptr [rbp-48], 0
  jne .L580
  .L574x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L581
  .L580:
  cmp qword ptr [rbp-48], 1
  jne .L582
  .L580x:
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
  mov rax, 0
  jmp .L583
  .L582:
  cmp qword ptr [rbp-48], 2
  jne .L584
  .L582x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L585
  .L584:
  cmp qword ptr [rbp-48], 4
  jne .L586
  .L584x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L587
  .L586:
  cmp qword ptr [rbp-48], 8
  jne .L588
  .L586x:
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
  mov rax, 0
  jmp .L589
  .L588:
  cmp qword ptr [rbp-48], 9
  jne .L590
  .L588x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L591
  .L590:
  cmp qword ptr [rbp-48], 10
  jne .L592
  .L590x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L593
  .L592:
  cmp qword ptr [rbp-48], 11
  jne .L594
  .L592x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L595
  .L594:
  cmp qword ptr [rbp-48], 13
  jne .L596
  .L594x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L597
  .L596:
  call rt_trap_impossible
  .L597:
  .L595:
  .L593:
  .L591:
  .L589:
  .L587:
  .L585:
  .L583:
  .L581:
  .L575:
  .L573:
  .L569:
  .L567:
  .L561:
  .L559:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyValueHasRigidNVar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyValueHasRigidNVar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L598:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L599
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar
  test rax, rax
  je .L601
  mov rax, 1
  jmp .L602
  .L601:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L598
  .L602:
  jmp .L600
  .L599:
  cmp qword ptr [rbp-48], 0
  jne .L603
  .L599x:
  mov rax, 0
  jmp .L604
  .L603:
  call rt_trap_impossible
  .L604:
  .L600:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidClassArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidClassArg:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L605:
  mov rdi, [rbp-16]
  mov rsi, 64
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueHasRigidNVar
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyRigidClassArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyRigidClassArg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L606:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L607
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidClassArg
  test rax, rax
  je .L609
  mov rax, 1
  jmp .L610
  .L609:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L606
  .L610:
  jmp .L608
  .L607:
  cmp qword ptr [rbp-40], 0
  jne .L611
  .L607x:
  mov rax, 0
  jmp .L612
  .L611:
  call rt_trap_impossible
  .L612:
  .L608:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L613:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyRigidClassArg
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_rigidSearchFast
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_rigidSearchFast:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L614:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
  test rax, rax
  je .L615
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchCandidates
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allInstancesMono
  .L615:
  mov rax, 0
  .L616:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqClassName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqClassName:
  lea rax, [rip + .Llit_10]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordClassName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordClassName:
  lea rax, [rip + .Llit_11]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numClassName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numClassName:
  lea rax, [rip + .Llit_12]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_classHasProjection
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_classHasProjection:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L617:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L618
  mov rax, 0
  jmp .L619
  .L618:
  cmp qword ptr [rbp-72], 1
  jne .L620
  .L618x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjection
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L620:
  call rt_trap_impossible
  .L621:
  .L619:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findEqClass
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findEqClass:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L622:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findClassByMethod
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L623
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L624
  .L623:
  cmp qword ptr [rbp-56], 0
  jne .L625
  .L623x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqClassName]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass
  .L625:
  call rt_trap_impossible
  .L626:
  .L624:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findOrdClass
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findOrdClass:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L627:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findClassByMethod
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L628
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L629
  .L628:
  cmp qword ptr [rbp-56], 0
  jne .L630
  .L628x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordClassName]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findClass
  .L630:
  call rt_trap_impossible
  .L631:
  .L629:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L632:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitOnDot
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitLastDot
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Pair_x46_secondOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpShort
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpShort:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L633:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L634:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpRuntime
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpRuntime:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L635:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqMethodOps
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqMethodOps:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordMethodOps
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordMethodOps:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_24]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numMethodOps
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numMethodOps:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_32]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpShort
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpShort:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L636:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L637
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpShort
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L639
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L640
  .L639:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L636
  .L640:
  jmp .L638
  .L637:
  cmp qword ptr [rbp-40], 0
  jne .L641
  .L637x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L642
  .L641:
  call rt_trap_impossible
  .L642:
  .L638:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpProjection
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpProjection:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L643:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L644
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpShort
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_classHasProjection
  test rax, rax
  je .L646
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L647
  .L646:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L643
  .L647:
  jmp .L645
  .L644:
  cmp qword ptr [rbp-56], 0
  jne .L648
  .L644x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L649
  .L648:
  call rt_trap_impossible
  .L649:
  .L645:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L650:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpShort
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L651
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  jmp .L652
  .L651:
  cmp qword ptr [rbp-72], 0
  jne .L653
  .L651x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpProjection
  .L653:
  call rt_trap_impossible
  .L654:
  .L652:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isEqMethod
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isEqMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L655:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqClassName]
  mov rdx, [rbp-24]
  mov rcx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_eqMethodOps]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L656
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L657
  .L656:
  cmp qword ptr [rbp-40], 0
  jne .L658
  .L656x:
  mov rax, 0
  jmp .L659
  .L658:
  call rt_trap_impossible
  .L659:
  .L657:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isCmpMethod
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isCmpMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L660:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordClassName]
  mov rdx, [rbp-24]
  mov rcx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordMethodOps]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L661
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L662
  .L661:
  cmp qword ptr [rbp-40], 0
  jne .L663
  .L661x:
  mov rax, 0
  jmp .L664
  .L663:
  call rt_trap_impossible
  .L664:
  .L662:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numMethodOpName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numMethodOpName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L665:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numClassName]
  mov rdx, [rbp-24]
  mov rcx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_numMethodOps]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L666
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpName
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  jmp .L667
  .L666:
  cmp qword ptr [rbp-40], 0
  jne .L668
  .L666x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  jmp .L669
  .L668:
  call rt_trap_impossible
  .L669:
  .L667:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_projectionFor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_projectionFor:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L670:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_classMethodProjection
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_deferEqDict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_deferEqDict:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L671:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNext
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-24]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_MetaSpans_x46_newMetaAt
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 2
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 6
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 6
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 6
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-264], rax
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 6
  mov rax, [rbp-256]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-312], rax
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov rcx, [rbp-344]
  mov r8, [rbp-368]
  mov r9, [rbp-376]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddConstraint
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_cmpTypeTag
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_cmpTypeTag:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L672:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L673
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  jmp .L674
  .L673:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  test rax, rax
  je .L675
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L676
  .L675:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_str_eq
  test rax, rax
  je .L677
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  jmp .L678
  .L677:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L679
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  jmp .L680
  .L679:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  .L680:
  .L678:
  .L676:
  .L674:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_cmpRuntimeName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_cmpRuntimeName:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L681:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ordMethodOps]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_lookupBuiltinOpShort
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L682
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_cmpTypeTag
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L684
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_builtinOpRuntime
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_41]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rsi, [rbp-96]
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  jmp .L685
  .L684:
  cmp qword ptr [rbp-88], 0
  jne .L686
  .L684x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 92
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L686:
  call rt_trap_impossible
  .L687:
  .L685:
  jmp .L683
  .L682:
  cmp qword ptr [rbp-64], 0
  jne .L688
  .L682x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 92
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, [rbp-232]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L688:
  call rt_trap_impossible
  .L689:
  .L683:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyUnsolvedMetaArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyUnsolvedMetaArg:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L690:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L691
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue
  test rax, rax
  je .L693
  mov rax, 1
  jmp .L694
  .L693:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L690
  .L694:
  jmp .L692
  .L691:
  cmp qword ptr [rbp-40], 0
  jne .L695
  .L691x:
  mov rax, 0
  jmp .L696
  .L695:
  call rt_trap_impossible
  .L696:
  .L692:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgUnsolvedMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgUnsolvedMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L697:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyUnsolvedMetaArg
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_boolShortCircuit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_boolShortCircuit:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L698:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_str_eq
  test rax, rax
  je .L699
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 14
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 15
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  jmp .L700
  .L699:
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 14
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 15
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  .L700:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoalGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoalGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L701:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L702
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L704
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L706
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L707
  .L706:
  cmp qword ptr [rbp-144], 1
  jne .L708
  .L706x:
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L701
  .L708:
  call rt_trap_impossible
  .L709:
  .L707:
  jmp .L705
  .L704:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L701
  .L705:
  jmp .L703
  .L702:
  cmp qword ptr [rbp-40], 0
  jne .L710
  .L702x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L711
  .L710:
  call rt_trap_impossible
  .L711:
  .L703:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L712:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoalGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isLeftoverDictGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isLeftoverDictGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L713:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_interpTypeName]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L714
  mov rax, 0
  jmp .L715
  .L714:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L716
  mov rax, 0
  jmp .L717
  .L716:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyUnsolvedMetaArg
  test rax, rax
  je .L718
  mov rax, 0
  jmp .L719
  .L718:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
  xor rax, 1
  .L719:
  .L717:
  .L715:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L720:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L721
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L723
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L720
  .L723:
  cmp qword ptr [rbp-144], 0
  jne .L725
  .L723x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isLeftoverDictGoal
  test rax, rax
  je .L727
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_showResolvedValue
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L728
  .L727:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L720
  .L728:
  jmp .L726
  .L725:
  call rt_trap_impossible
  .L726:
  .L724:
  jmp .L722
  .L721:
  cmp qword ptr [rbp-40], 0
  jne .L729
  .L721x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L730
  .L729:
  call rt_trap_impossible
  .L730:
  .L722:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L731:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpSpanGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpSpanGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L732:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L733
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L735
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L732
  .L735:
  cmp qword ptr [rbp-144], 0
  jne .L737
  .L735x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_valueDictFamily
  mov qword ptr [rbp-168], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_interpTypeName]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call rt_str_eq
  test rax, rax
  je .L739
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L740
  .L739:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L732
  .L740:
  jmp .L738
  .L737:
  call rt_trap_impossible
  .L738:
  .L736:
  jmp .L734
  .L733:
  cmp qword ptr [rbp-40], 0
  jne .L741
  .L733x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L742
  .L741:
  call rt_trap_impossible
  .L742:
  .L734:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoalSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpGoalSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L743:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedInterpSpanGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberSpanGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberSpanGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L744:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L745
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L747
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L749
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L750
  .L749:
  cmp qword ptr [rbp-144], 1
  jne .L751
  .L749x:
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L744
  .L751:
  call rt_trap_impossible
  .L752:
  .L750:
  jmp .L748
  .L747:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L744
  .L748:
  jmp .L746
  .L745:
  cmp qword ptr [rbp-40], 0
  jne .L753
  .L745x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L754
  .L753:
  call rt_trap_impossible
  .L754:
  .L746:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoalSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberGoalSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L755:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedMemberSpanGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictSpanGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictSpanGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L756:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L757
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L759
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L756
  .L759:
  cmp qword ptr [rbp-144], 0
  jne .L761
  .L759x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isLeftoverDictGoal
  test rax, rax
  je .L763
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L764
  .L763:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L756
  .L764:
  jmp .L762
  .L761:
  call rt_trap_impossible
  .L762:
  .L760:
  jmp .L758
  .L757:
  cmp qword ptr [rbp-40], 0
  jne .L765
  .L757x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L766
  .L765:
  call rt_trap_impossible
  .L766:
  .L758:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L767:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictSpanGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalMetaGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalMetaGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L768:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L769
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L771
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L768
  .L771:
  cmp qword ptr [rbp-144], 0
  jne .L773
  .L771x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isLeftoverDictGoal
  test rax, rax
  je .L775
  mov rax, [rbp-88]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L776
  .L775:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L768
  .L776:
  jmp .L774
  .L773:
  call rt_trap_impossible
  .L774:
  .L772:
  jmp .L770
  .L769:
  cmp qword ptr [rbp-40], 0
  jne .L777
  .L769x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L778
  .L777:
  call rt_trap_impossible
  .L778:
  .L770:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L779:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalMetaGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberWeakenProof
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberWeakenProof:
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L780:
  mov rax, [rbp-16]
  test rax, rax
  jg .L781
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L782
  .L781:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L783
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L784
  .L783:
  cmp qword ptr [rbp-88], 1
  jne .L785
  .L783x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 6
  jne .L787
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L789
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L791
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L793
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-304], rax
  sub rsp, 8
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  push rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov rcx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r8, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r9, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberWeakenProof
  add rsp, 16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 0
  jne .L795
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  jmp .L796
  .L795:
  cmp qword ptr [rbp-328], 1
  jne .L797
  .L795x:
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-376], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_thereCtorName]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctorValue
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  jmp .L798
  .L797:
  call rt_trap_impossible
  .L798:
  .L796:
  jmp .L794
  .L793:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 0
  mov rax, [rbp-544]
  .L794:
  jmp .L792
  .L791:
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  .L792:
  jmp .L790
  .L789:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-560]
  .L790:
  jmp .L788
  .L787:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  .L788:
  jmp .L786
  .L785:
  call rt_trap_impossible
  .L786:
  .L784:
  .L782:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberWeakenGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberWeakenGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L799:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L800
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L802
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L803
  .L802:
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L803:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnvAt
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-184]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberSpine
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L804
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberSpine
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L806
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov rdx, [rbp-344]
  mov rcx, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L808
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L799
  .L808:
  cmp qword ptr [rbp-368], 0
  jne .L810
  .L808x:
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, 64
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-464], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 3
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-496], rax
  sub rsp, 8
  mov rax, [rbp-496]
  push rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, [rbp-408]
  mov rcx, [rbp-416]
  mov r8, [rbp-424]
  mov r9, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberWeakenProof
  add rsp, 16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 1
  jne .L812
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-608]
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  jmp .L813
  .L812:
  cmp qword ptr [rbp-520], 0
  jne .L814
  .L812x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L799
  .L814:
  call rt_trap_impossible
  .L815:
  .L813:
  jmp .L811
  .L810:
  call rt_trap_impossible
  .L811:
  .L809:
  jmp .L807
  .L806:
  cmp qword ptr [rbp-288], 0
  jne .L816
  .L806x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L799
  .L816:
  call rt_trap_impossible
  .L817:
  .L807:
  jmp .L805
  .L804:
  cmp qword ptr [rbp-232], 0
  jne .L818
  .L804x:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  jmp .L819
  .L818:
  call rt_trap_impossible
  .L819:
  .L805:
  jmp .L801
  .L800:
  cmp qword ptr [rbp-64], 0
  jne .L820
  .L800x:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  jmp .L821
  .L820:
  call rt_trap_impossible
  .L821:
  .L801:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberWeaken
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberWeaken:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L822:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberWeakenGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L823:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch_lam831
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch_lam831:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L824:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L825
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L827
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  jmp .L828
  .L827:
  mov rax, 3
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call rt_log_on
  test rax, rax
  je .L829
  mov rax, 3
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_45]
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch_lam831_1]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-208]
  call vuna_Base_x46_Data_x46_String_x46_join
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-216]
  call rt_log_emit
  jmp .L830
  .L829:
  mov rax, 0
  .L830:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instMatchInst_1]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_joinInstNames
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 84
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-304]
  mov rdx, [rbp-312]
  mov rcx, [rbp-320]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L828:
  jmp .L826
  .L825:
  cmp qword ptr [rbp-56], 0
  jne .L832
  .L825x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_missingInstance
  .L832:
  call rt_trap_impossible
  .L833:
  .L826:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L834:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  test rax, rax
  jg .L835
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_exhaustedInstance
  .L835:
  mov rax, 3
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_log_on
  test rax, rax
  je .L837
  mov rax, 3
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_48]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_rigidSearchFast
  test rax, rax
  je .L839
  lea rax, [rip + .Llit_49]
  jmp .L840
  .L839:
  lea rax, [rip + .Llit_50]
  .L840:
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_51]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_log_emit
  jmp .L838
  .L837:
  mov rax, 0
  .L838:
  mov rdi, [rbp-24]
  mov rsi, 0
  mov rdx, [rbp-48]
  mov rcx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_localDictLookup
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L841
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L842
  .L841:
  cmp qword ptr [rbp-176], 0
  jne .L843
  .L841x:
  mov rdi, [rbp-80]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_rigidSearchFast
  test rax, rax
  je .L845
  mov rdi, [rbp-80]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaCandidateExists
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L846
  .L845:
  mov rax, 0
  .L846:
  test rax, rax
  je .L847
  .L846x:
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_missingInstance
  .L847:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchCandidates
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specificInstances
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  push rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  push rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r8, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov r9, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_matchInstances
  add rsp, 16
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 0
  jne .L849
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov rcx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r8, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r9, [rbp-384]
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaDict
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 1
  jne .L851
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  jmp .L852
  .L851:
  cmp qword ptr [rbp-408], 0
  jne .L853
  .L851x:
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 0
  jne .L855
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchCandidates
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_blanketInstances
  mov qword ptr [rbp-528], rax
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  push rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  push rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov rcx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov r8, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov r9, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_matchInstances
  add rsp, 16
  mov qword ptr [rbp-552], rax
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L857
  mov rax, [rbp-304]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L859
  mov rax, 1
  jmp .L860x
  .L859:
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+16]
  .L860:
  test rax, rax
  je .L861
  .L860x:
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_exhaustedInstance
  .L861:
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_missingInstance
  .L857:
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rcx, [rbp-704]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch
  .L858:
  jmp .L856
  .L855:
  cmp qword ptr [rbp-456], 1
  jne .L863
  .L855x:
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-728]
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  jmp .L864
  .L863:
  call rt_trap_impossible
  .L864:
  .L856:
  jmp .L854
  .L853:
  call rt_trap_impossible
  .L854:
  .L852:
  jmp .L850
  .L849:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rsi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rcx, [rbp-776]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_finishInstanceSearch
  .L850:
  .L848:
  jmp .L844
  .L843:
  call rt_trap_impossible
  .L844:
  .L842:
  .L836:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaDict
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaDict:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L865:
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 3
  jne .L866
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L868
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaCandidateExists
  test rax, rax
  je .L870
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-176], rax
  mov rax, 0
  push rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  push rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r9, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaArgs
  add rsp, 16
  jmp .L871
  .L870:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  .L871:
  jmp .L869
  .L868:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  .L869:
  jmp .L867
  .L866:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  .L867:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaArgs_lam879
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaArgs_lam879:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaArgs:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov rbx, rax
  .L872:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L873
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_viaWrapperOf
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L875
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-64], rax
  add rbx, 1
  jmp .L872
  .L875:
  cmp qword ptr [rbp-120], 1
  jne .L877
  .L875x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_replaceAt
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 3
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r8, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r9, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstFuel
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryViaArgs_lam879_1]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L877:
  call rt_trap_impossible
  .L878:
  .L876:
  jmp .L874
  .L873:
  cmp qword ptr [rbp-88], 0
  jne .L880
  .L873x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L881
  .L880:
  call rt_trap_impossible
  .L881:
  .L874:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_matchInstances
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_matchInstances:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L882:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  push rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  push rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_scanInstances
  add rsp, 32
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_scanInstances
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_scanInstances:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+56]
  mov r12, rax
  .L883:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L884
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov r11, rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  sub rsp, 8
  mov rax, [rbp-176]
  push rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, r11
  mov rcx, [rbp-152]
  mov r8, [rbp-160]
  mov r9, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst
  add rsp, 16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L886
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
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
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L888
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  jmp .L889
  .L888:
  cmp qword ptr [rbp-272], 0
  jne .L890
  .L888x:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  jmp .L891
  .L890:
  call rt_trap_impossible
  .L891:
  .L889:
  mov qword ptr [rbp-80], rax
  jmp .L883
  .L886:
  cmp qword ptr [rbp-192], 1
  jne .L892
  .L886x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], rax
  jmp .L883
  .L892:
  cmp qword ptr [rbp-192], 2
  jne .L894
  .L892x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], rax
  mov r12, 1
  jmp .L883
  .L894:
  call rt_trap_impossible
  .L895:
  .L893:
  .L887:
  jmp .L885
  .L884:
  cmp qword ptr [rbp-104], 0
  jne .L896
  .L884x:
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L898
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  jmp .L899
  .L898:
  cmp qword ptr [rbp-336], 0
  jne .L900
  .L898x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L901
  .L900:
  call rt_trap_impossible
  .L901:
  .L899:
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-360], r12
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L897
  .L896:
  call rt_trap_impossible
  .L897:
  .L885:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam907
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam907:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 4
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam918
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam918:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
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
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam919
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam919:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam920
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam920:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst:
  push rbp
  mov rbp, rsp
  sub rsp, 768
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L902:
  mov rax, [rbp-32]
  test rax, rax
  jg .L903
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L904
  .L903:
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocTeleMetas
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, 3
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_log_on
  test rax, rax
  je .L905
  mov rax, 3
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_57]
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_58]
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-232]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_log_emit
  jmp .L906
  .L905:
  mov rax, 0
  .L906:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam907_1]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r8, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_conv
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L908
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+8]
  mov rax, 3
  mov qword ptr [rbp-368], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call rt_log_on
  test rax, rax
  je .L910
  mov rax, 3
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
  mov rsi, rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call rt_str_concat
  mov qword ptr [rbp-400], rax
  lea rax, [rip + .Llit_54]
  mov rsi, rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call rt_str_concat
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call rt_str_concat
  mov qword ptr [rbp-400], rax
  lea rax, [rip + .Llit_55]
  mov rsi, rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call rt_str_concat
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call rt_str_concat
  mov qword ptr [rbp-400], rax
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  call rt_log_emit
  jmp .L911
  .L910:
  mov rax, 0
  .L911:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  jmp .L909
  .L908:
  cmp qword ptr [rbp-352], 0
  jne .L912
  .L908x:
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveTeleMetas
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 0
  jne .L914
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  jmp .L915
  .L914:
  cmp qword ptr [rbp-472], 1
  jne .L916
  .L914x:
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam918]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam919]
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryMatchInst_lam920]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-32]
  sub rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-648]
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-656], rax
  sub rsp, 8
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  push rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov rcx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov r8, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov r9, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveDictCtxs
  add rsp, 16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  cmp qword ptr [rbp-672], 0
  jne .L921
  mov rdx, [rbp-664]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 2
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  jmp .L922
  .L921:
  cmp qword ptr [rbp-672], 1
  jne .L923
  .L921x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  jmp .L924
  .L923:
  cmp qword ptr [rbp-672], 2
  jne .L925
  .L923x:
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-760]
  mov qword ptr [rdx], 2
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  jmp .L926
  .L925:
  call rt_trap_impossible
  .L926:
  .L924:
  .L922:
  jmp .L917
  .L916:
  call rt_trap_impossible
  .L917:
  .L915:
  jmp .L913
  .L912:
  call rt_trap_impossible
  .L913:
  .L909:
  .L904:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveDictCtxs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveDictCtxs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L927:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L928
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-88]
  mov r9, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstFuel
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L930
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 2
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-64], rax
  jmp .L927
  .L930:
  cmp qword ptr [rbp-120], 1
  jne .L932
  .L930x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instOutOfFuelDiag
  test rax, rax
  je .L934
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 2
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L935
  .L934:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  .L935:
  jmp .L933
  .L932:
  call rt_trap_impossible
  .L933:
  .L931:
  jmp .L929
  .L928:
  cmp qword ptr [rbp-80], 0
  jne .L936
  .L928x:
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L937
  .L936:
  call rt_trap_impossible
  .L937:
  .L929:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .p2align 4
  .L938:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instDepthBound]
  mov rcx, [rbp-32]
  mov r8, [rbp-40]
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstance
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstance:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L939:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveRowGoalsCtxGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveRowGoalsCtxGo:
  push rbp
  mov rbp, rsp
  sub rsp, 1184
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L940:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L941
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdi, [rbp-48]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L943
  mov rax, 64
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookup
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L945
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveRowMeta
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L947
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L947:
  cmp qword ptr [rbp-256], 1
  jne .L949
  .L947x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  jmp .L950
  .L949:
  call rt_trap_impossible
  .L950:
  .L948:
  jmp .L946
  .L945:
  cmp qword ptr [rbp-192], 1
  jne .L951
  .L945x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 59
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L951:
  cmp qword ptr [rbp-192], 3
  jne .L953
  .L951x:
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Base_x46_Data_x46_String_x46_join
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 84
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-400], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Base_x46_Data_x46_String_x46_join
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rcx, [rbp-424]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L953:
  cmp qword ptr [rbp-192], 2
  jne .L955
  .L953x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberProofUnify
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L957
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_ctxMemberWeaken
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 0
  jne .L959
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx], 59
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L959:
  cmp qword ptr [rbp-472], 1
  jne .L961
  .L959x:
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-584]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov rdx, [rbp-568]
  mov rcx, [rbp-592]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveRowMeta
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 0
  jne .L963
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L963:
  cmp qword ptr [rbp-608], 1
  jne .L965
  .L963x:
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  jmp .L966
  .L965:
  call rt_trap_impossible
  .L966:
  .L964:
  jmp .L962
  .L961:
  call rt_trap_impossible
  .L962:
  .L960:
  jmp .L958
  .L957:
  cmp qword ptr [rbp-448], 1
  jne .L967
  .L957x:
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-704]
  mov rsi, [rbp-712]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov rdx, [rbp-696]
  mov rcx, [rbp-720]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveRowMeta
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  cmp qword ptr [rbp-736], 0
  jne .L969
  mov rdx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L969:
  cmp qword ptr [rbp-736], 1
  jne .L971
  .L969x:
  mov rdx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  jmp .L972
  .L971:
  call rt_trap_impossible
  .L972:
  .L970:
  jmp .L968
  .L967:
  call rt_trap_impossible
  .L968:
  .L958:
  jmp .L956
  .L955:
  call rt_trap_impossible
  .L956:
  .L954:
  .L952:
  .L946:
  jmp .L944
  .L943:
  mov rdi, [rbp-48]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L973
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-808]
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L973:
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-816]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyUnsolvedMetaArg
  test rax, rax
  je .L975
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-840]
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L975:
  mov rdi, [rbp-48]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
  test rax, rax
  je .L977
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-848]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allInstancesMono
  jmp .L978
  .L977:
  mov rax, 0
  .L978:
  test rax, rax
  je .L979
  .L978x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-872]
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L979:
  mov rax, [rbp-16]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-880]
  mov rsi, [rbp-888]
  mov rdx, [rbp-896]
  mov rcx, [rbp-904]
  mov r8, [rbp-912]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L981
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-968]
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L981:
  cmp qword ptr [rbp-936], 0
  jne .L983
  .L981x:
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-984]
  mov rax, [rdx]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-984]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-1000]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1000]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-1032], rax
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1056]
  mov rsi, [rbp-1064]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1008]
  mov rsi, [rbp-1016]
  mov rdx, [rbp-1024]
  mov rcx, [rbp-1032]
  mov r8, [rbp-1048]
  mov r9, [rbp-1072]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_solveMeta
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1088], rax
  cmp qword ptr [rbp-1088], 0
  jne .L985
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1096]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1104]
  mov rsi, [rbp-1112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L985:
  cmp qword ptr [rbp-1088], 1
  jne .L987
  .L985x:
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1128]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-56], rax
  jmp .L940
  .L987:
  call rt_trap_impossible
  .L988:
  .L986:
  jmp .L984
  .L983:
  call rt_trap_impossible
  .L984:
  .L982:
  .L980:
  .L976:
  .L974:
  .L944:
  jmp .L942
  .L941:
  cmp qword ptr [rbp-72], 0
  jne .L989
  .L941x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rsi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPending
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  jmp .L990
  .L989:
  call rt_trap_impossible
  .L990:
  .L942:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveRowGoalsCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveRowGoalsCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L991:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  mov r9, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveRowGoalsCtxGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryResolveDictGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryResolveDictGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L992:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  test rax, rax
  jle .L993
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  jmp .L994
  .L993:
  mov rdi, [rbp-24]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L995
  mov rdi, 64
  mov rsi, 0
  mov rdx, [rbp-24]
  mov rcx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_memberLookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L997
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-96]
  mov rdx, [rbp-72]
  mov rcx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_solveRowMeta
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L999
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  jmp .L1000
  .L999:
  cmp qword ptr [rbp-152], 1
  jne .L1001
  .L999x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  jmp .L1002
  .L1001:
  call rt_trap_impossible
  .L1002:
  .L1000:
  jmp .L998
  .L997:
  cmp qword ptr [rbp-120], 1
  jne .L1003
  .L997x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  jmp .L1004
  .L1003:
  cmp qword ptr [rbp-120], 3
  jne .L1005
  .L1003x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  jmp .L1006
  .L1005:
  cmp qword ptr [rbp-120], 2
  jne .L1007
  .L1005x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  jmp .L1008
  .L1007:
  call rt_trap_impossible
  .L1008:
  .L1006:
  .L1004:
  .L998:
  jmp .L996
  .L995:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictClassArgs
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1009
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  jmp .L1010
  .L1009:
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_anyUnsolvedMetaArg
  test rax, rax
  je .L1011
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  jmp .L1012
  .L1011:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
  test rax, rax
  je .L1013
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allInstancesMono
  jmp .L1014
  .L1013:
  mov rax, 0
  .L1014:
  test rax, rax
  je .L1015
  .L1014x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  jmp .L1016
  .L1015:
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, 0
  mov qword ptr [rbp-320], rax
  mov rax, 0
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  mov rax, 0
  mov qword ptr [rbp-344], rax
  mov rax, 0
  mov qword ptr [rbp-352], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstance
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L1017
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  jmp .L1018
  .L1017:
  cmp qword ptr [rbp-392], 0
  jne .L1019
  .L1017x:
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-472], rax
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov qword ptr [rbp-488], rax
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov rdx, [rbp-464]
  mov rcx, [rbp-472]
  mov r8, [rbp-488]
  mov r9, [rbp-520]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_solveMeta
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 0
  jne .L1021
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  jmp .L1022
  .L1021:
  cmp qword ptr [rbp-536], 1
  jne .L1023
  .L1021x:
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  jmp .L1024
  .L1023:
  call rt_trap_impossible
  .L1024:
  .L1022:
  jmp .L1020
  .L1019:
  call rt_trap_impossible
  .L1020:
  .L1018:
  .L1016:
  .L1012:
  .L1010:
  .L996:
  .L994:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoalsFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoalsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1025:
  test rbx, rbx
  jg .L1026
  .L1025x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1027
  .L1026:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPopPending
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1028
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L1030
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-32], rax
  jmp .L1025
  .L1030:
  cmp qword ptr [rbp-200], 0
  jne .L1032
  .L1030x:
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecTriedAt
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L1034
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  cmp rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  jne .L1036
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoalsFuel
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPushPending
  .L1036:
  mov rdi, [rbp-168]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L1038
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L1039
  .L1038:
  mov rax, [rbp-280]
  .L1039:
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-328], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-168]
  mov rdx, [rbp-80]
  mov rcx, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryResolveDictGoal
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L1040
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-32], rax
  jmp .L1025
  .L1040:
  cmp qword ptr [rbp-368], 0
  jne .L1042
  .L1040x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoalsFuel
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, [rbp-104]
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRecordTried
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, [rbp-344]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPushPending
  .L1042:
  call rt_trap_impossible
  .L1043:
  .L1041:
  .L1037:
  jmp .L1035
  .L1034:
  cmp qword ptr [rbp-232], 0
  jne .L1044
  .L1034x:
  mov rdi, [rbp-168]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isMemberDomain
  test rax, rax
  je .L1046
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L1047
  .L1046:
  mov rax, [rbp-424]
  .L1047:
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-472], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-168]
  mov rdx, [rbp-80]
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_tryResolveDictGoal
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L1048
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-32], rax
  jmp .L1025
  .L1048:
  cmp qword ptr [rbp-512], 0
  jne .L1050
  .L1048x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoalsFuel
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, [rbp-104]
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRecordTried
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-488]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPushPending
  .L1050:
  call rt_trap_impossible
  .L1051:
  .L1049:
  jmp .L1045
  .L1044:
  call rt_trap_impossible
  .L1045:
  .L1035:
  jmp .L1033
  .L1032:
  call rt_trap_impossible
  .L1033:
  .L1031:
  jmp .L1029
  .L1028:
  cmp qword ptr [rbp-56], 0
  jne .L1052
  .L1028x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1053
  .L1052:
  call rt_trap_impossible
  .L1053:
  .L1029:
  .L1027:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoals:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1054:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDictPassIdle
  test rax, rax
  je .L1055
  mov rax, [rbp-24]
  jmp .L1056
  .L1055:
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_pendingBucket
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_resolveDictGoalsFuel
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPassMarker
  .L1056:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeEqTy_lam1060
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeEqTy_lam1060:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 6
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeEqTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeEqTy:
  push rbp
  mov rbp, rsp
  sub rsp, 880
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L1057:
  mov rdi, [rbp-72]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_builtinEqTyName
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1058
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_eqRuntimeName
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeEqTy_lam1060]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1058:
  cmp qword ptr [rbp-96], 0
  jne .L1061
  .L1058x:
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findEqClass
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L1063
  mov rdi, [rbp-72]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 55
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L1063:
  cmp qword ptr [rbp-160], 1
  jne .L1065
  .L1063x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  call rt_str_eq
  test rax, rax
  je .L1067
  mov rax, 1
  jmp .L1068x
  .L1067:
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  call rt_str_eq
  .L1068:
  test rax, rax
  je .L1069
  .L1068x:
  mov rax, [rbp-224]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_projectionFor
  jmp .L1070
  .L1069:
  mov rax, [rbp-32]
  .L1070:
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-312]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 3
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-392]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgUnsolvedMeta
  test rax, rax
  je .L1071
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-464], rax
  sub rsp, 8
  mov rax, [rbp-464]
  push rax
  mov rax, [rbp-456]
  push rax
  mov rax, [rbp-448]
  push rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov rdx, [rbp-416]
  mov rcx, [rbp-424]
  mov r8, [rbp-432]
  mov r9, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_deferEqDict
  add rsp, 32
  jmp .L1072
  .L1071:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  mov rcx, [rbp-392]
  mov r8, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L1073
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-392]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
  test rax, rax
  je .L1075
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-568], rax
  sub rsp, 8
  mov rax, [rbp-568]
  push rax
  mov rax, [rbp-560]
  push rax
  mov rax, [rbp-552]
  push rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov rdx, [rbp-520]
  mov rcx, [rbp-528]
  mov r8, [rbp-536]
  mov r9, [rbp-544]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_deferEqDict
  add rsp, 32
  jmp .L1076
  .L1075:
  mov rax, [rbp-496]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  .L1076:
  jmp .L1074
  .L1073:
  cmp qword ptr [rbp-488], 0
  jne .L1077
  .L1073x:
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 2
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-648], rax
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov qword ptr [rbp-664], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 6
  mov rax, [rbp-640]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-688], rax
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx], 2
  mov rax, [rbp-696]
  mov qword ptr [rbp-704], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov qword ptr [rdx], 6
  mov rax, [rbp-680]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-728], rax
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-744], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 6
  mov rax, [rbp-720]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-768], rax
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-776]
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov qword ptr [rbp-784], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-792]
  mov qword ptr [rdx], 6
  mov rax, [rbp-760]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-800], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-824]
  mov qword ptr [rdx], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-840]
  mov qword ptr [rdx], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-856]
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-872]
  mov qword ptr [rdx], 0
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  jmp .L1078
  .L1077:
  call rt_trap_impossible
  .L1078:
  .L1074:
  .L1072:
  jmp .L1066
  .L1065:
  call rt_trap_impossible
  .L1066:
  .L1064:
  jmp .L1062
  .L1061:
  call rt_trap_impossible
  .L1062:
  .L1059:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeCmpTy_lam1082
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeCmpTy_lam1082:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-48], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 6
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeCmpTy
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeCmpTy:
  push rbp
  mov rbp, rsp
  sub rsp, 928
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L1079:
  mov rdi, [rbp-72]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_cmpBuiltinTyName
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1080
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_cmpRuntimeName
  mov qword ptr [rbp-136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_specializeCmpTy_lam1082]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1080:
  cmp qword ptr [rbp-96], 0
  jne .L1083
  .L1080x:
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_findOrdClass
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1085
  mov rdi, [rbp-72]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 92
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L1085:
  cmp qword ptr [rbp-168], 1
  jne .L1087
  .L1085x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  call rt_str_eq
  test rax, rax
  je .L1089
  mov rax, 1
  jmp .L1090x
  .L1089:
  mov rax, [rbp-32]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  call rt_str_eq
  .L1090:
  test rax, rax
  je .L1091
  .L1090x:
  mov rax, 1
  jmp .L1092x
  .L1091:
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  call rt_str_eq
  .L1092:
  test rax, rax
  je .L1093
  .L1092x:
  mov rax, 1
  jmp .L1094x
  .L1093:
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  call rt_str_eq
  .L1094:
  test rax, rax
  je .L1095
  .L1094x:
  mov rax, [rbp-248]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_methodShortOf
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_projectionFor
  jmp .L1096
  .L1095:
  mov rax, [rbp-32]
  .L1096:
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-368]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-384], rax
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 3
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-448]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_dictArgUnsolvedMeta
  test rax, rax
  je .L1097
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-520], rax
  sub rsp, 8
  mov rax, [rbp-520]
  push rax
  mov rax, [rbp-512]
  push rax
  mov rax, [rbp-504]
  push rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov rdx, [rbp-472]
  mov rcx, [rbp-480]
  mov r8, [rbp-488]
  mov r9, [rbp-496]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_deferEqDict
  add rsp, 32
  jmp .L1098
  .L1097:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-72]
  mov rcx, [rbp-448]
  mov r8, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 1
  jne .L1099
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-448]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isRigidDictArg
  test rax, rax
  je .L1101
  mov rax, [rbp-16]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-624], rax
  sub rsp, 8
  mov rax, [rbp-624]
  push rax
  mov rax, [rbp-616]
  push rax
  mov rax, [rbp-608]
  push rax
  mov rdi, [rbp-560]
  mov rsi, [rbp-568]
  mov rdx, [rbp-576]
  mov rcx, [rbp-584]
  mov r8, [rbp-592]
  mov r9, [rbp-600]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_deferEqDict
  add rsp, 32
  jmp .L1102
  .L1101:
  mov rax, [rbp-552]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  .L1102:
  jmp .L1100
  .L1099:
  cmp qword ptr [rbp-544], 0
  jne .L1103
  .L1099x:
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 2
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-704], rax
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov qword ptr [rdx], 0
  mov rax, [rbp-712]
  mov qword ptr [rbp-720], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-728]
  mov qword ptr [rdx], 6
  mov rax, [rbp-696]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-744], rax
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 2
  mov rax, [rbp-752]
  mov qword ptr [rbp-760], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 6
  mov rax, [rbp-736]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-784], rax
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-792]
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-800], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-808]
  mov qword ptr [rdx], 6
  mov rax, [rbp-776]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-824], rax
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rbp-840], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-848]
  mov qword ptr [rdx], 6
  mov rax, [rbp-816]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-856], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-880]
  mov qword ptr [rdx], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-896]
  mov qword ptr [rdx], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-912]
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-928]
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  jmp .L1104
  .L1103:
  call rt_trap_impossible
  .L1104:
  .L1100:
  .L1098:
  jmp .L1088
  .L1087:
  call rt_trap_impossible
  .L1088:
  .L1086:
  jmp .L1084
  .L1083:
  call rt_trap_impossible
  .L1084:
  .L1081:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalExhaustedGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalExhaustedGo:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1105:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1106
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+40]
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1108
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1105
  .L1108:
  cmp qword ptr [rbp-152], 0
  jne .L1110
  .L1108x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_isLeftoverDictGoal
  test rax, rax
  je .L1112
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L1114
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  jmp .L1115
  .L1114:
  cmp qword ptr [rbp-184], 0
  jne .L1116
  .L1114x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, 0
  mov qword ptr [rbp-224], rax
  mov rax, 0
  mov qword ptr [rbp-232], rax
  mov rax, 0
  mov qword ptr [rbp-240], rax
  mov rax, 0
  mov qword ptr [rbp-248], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L1117
  .L1116:
  call rt_trap_impossible
  .L1117:
  .L1115:
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_searchInstanceIn
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L1118
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-288]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_instOutOfFuelDiag
  test rax, rax
  je .L1120
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L1121
  .L1120:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  .L1121:
  jmp .L1119
  .L1118:
  cmp qword ptr [rbp-280], 0
  jne .L1122
  .L1118x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L1123
  .L1122:
  call rt_trap_impossible
  .L1123:
  .L1119:
  jmp .L1113
  .L1112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1105
  .L1113:
  jmp .L1111
  .L1110:
  call rt_trap_impossible
  .L1111:
  .L1109:
  jmp .L1107
  .L1106:
  cmp qword ptr [rbp-48], 0
  jne .L1124
  .L1106x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  jmp .L1125
  .L1124:
  call rt_trap_impossible
  .L1125:
  .L1107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalExhausted
vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalExhausted:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1126:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_firstUnsolvedDictGoalExhaustedGo
.section .note.GNU-stack,"",@progbits
