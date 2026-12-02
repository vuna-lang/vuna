.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 33
  .ascii "IR group order is inconsistent: `"
.Llit_1:
  .quad 45
  .ascii "` referenced before it is defined (group of `"
.Llit_2:
  .quad 2
  .ascii "`)"
.Llit_3:
  .quad 29
  .ascii "IR saturated runtime symbol `"
.Llit_4:
  .quad 23
  .ascii "` has the wrong arity ("
.Llit_5:
  .quad 1
  .ascii ")"
.Llit_6:
  .quad 12
  .ascii "definition `"
.Llit_7:
  .quad 6
  .ascii "` has "
.Llit_8:
  .quad 42
  .ascii " runtime parameters but its signature has "
.Llit_9:
  .quad 13
  .ascii "constructor `"
.Llit_10:
  .quad 29
  .ascii " runtime arguments, expected "
.Llit_11:
  .quad 21
  .ascii "` belongs to family `"
.Llit_12:
  .quad 8
  .ascii "`, not `"
.Llit_13:
  .quad 1
  .ascii "`"
.Llit_14:
  .quad 42
  .ascii "IR references an undeclared constructor: `"
.Llit_15:
  .quad 31
  .ascii "runtime binder has no stable id"
.Llit_16:
  .quad 41
  .ascii "duplicate binder id in the same telescope"
.Llit_17:
  .quad 62
  .ascii "binder type annotation has the wrong type argument count for `"
.Llit_18:
  .quad 12
  .ascii "` (expected "
.Llit_19:
  .quad 6
  .ascii ", got "
.Llit_20:
  .quad 36
  .ascii "negative runtime type parameter slot"
.Llit_21:
  .quad 28
  .ascii "runtime type parameter slot "
.Llit_22:
  .quad 34
  .ascii " is out of range (declaration has "
.Llit_23:
  .quad 17
  .ascii " type parameters)"
.Llit_24:
  .quad 34
  .ascii "` has an invalid runtime signature"
.Llit_25:
  .quad 45
  .ascii "IR application has an empty runtime type slot"
.Llit_26:
  .quad 9
  .ascii "IR node `"
.Llit_27:
  .quad 32
  .ascii "` has an empty runtime type slot"
.Llit_28:
  .quad 47
  .ascii "erased binder carries a runtime type annotation"
.Llit_29:
  .quad 71
  .ascii "constructor application has the wrong runtime type argument count for `"
.Llit_30:
  .quad 6
  .ascii "update"
.Llit_31:
  .quad 10
  .ascii "projection"
.Llit_32:
  .quad 14
  .ascii "case scrutinee"
.Llit_33:
  .quad 4
  .ascii "case"
.Llit_34:
  .quad 46
  .ascii "IR lambda carries an erased binder placeholder"
.Llit_35:
  .quad 6
  .ascii "lambda"
.Llit_36:
  .quad 12
  .ascii "ir-binder-ty"
.Llit_37:
  .quad 8
  .ascii "ir-scope"
.Llit_38:
  .quad 32
  .ascii "erased binder reached runtime IR"
.Llit_39:
  .quad 49
  .ascii "IR variable references a binder outside its scope"
.Llit_40:
  .quad 40
  .ascii "IR entry references an undefined main: `"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_firstMissingDep
vuna_Vuna_x46_Ir_x46_Validate_x46_firstMissingDep:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L0:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L3
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L5
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L0
  .L5:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  .L6:
  jmp .L4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L0
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-56], 0
  jne .L7
  .L1x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L8
  .L7:
  call rt_trap_impossible
  .L8:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnorderedDepGo
vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnorderedDepGo:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L9:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L10
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefDeps
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_firstMissingDep
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L12
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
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
  jmp .L13
  .L12:
  cmp qword ptr [rbp-112], 0
  jne .L14
  .L12x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L9
  .L14:
  call rt_trap_impossible
  .L15:
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-48], 0
  jne .L16
  .L10x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L17
  .L16:
  call rt_trap_impossible
  .L17:
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnorderedDep
vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnorderedDep:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L18:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnorderedDepGo
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo_lam22
vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo_lam22:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo
vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L20
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irGroupDefs
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo_lam22_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-104]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnorderedDep
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L23
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L19
  .L23:
  cmp qword ptr [rbp-120], 1
  jne .L25
  .L23x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L25:
  call rt_trap_impossible
  .L26:
  .L24:
  jmp .L21
  .L20:
  cmp qword ptr [rbp-48], 0
  jne .L27
  .L20x:
  mov rax, 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L28
  .L27:
  call rt_trap_impossible
  .L28:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrder
vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrder:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrderGo
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkSymbolRefs
vuna_Vuna_x46_Ir_x46_Validate_x46_checkSymbolRefs:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L30:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L31
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L33
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L30
  .L33:
  cmp qword ptr [rbp-64], 1
  jne .L35
  .L33x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  test rax, rax
  jle .L37
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irInlineArity
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_eq_int
  jmp .L38
  .L37:
  mov rax, 0
  .L38:
  test rax, rax
  je .L39
  .L38x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L30
  .L39:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L35:
  call rt_trap_impossible
  .L36:
  .L34:
  jmp .L32
  .L31:
  cmp qword ptr [rbp-32], 0
  jne .L41
  .L31x:
  mov rax, 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_maybeRunMain
vuna_Vuna_x46_Ir_x46_Validate_x46_maybeRunMain:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L44
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  jmp .L45
  .L44:
  cmp qword ptr [rbp-32], 0
  jne .L46
  .L44x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_targetSymbols
vuna_Vuna_x46_Ir_x46_Validate_x46_targetSymbols:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L48:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L49
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_maybeRunMain
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-168]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-176]
  call vuna_Base_x46_Data_x46_List_x46_append
  jmp .L50
  .L49:
  cmp qword ptr [rbp-72], 0
  jne .L51
  .L49x:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call vuna_Base_x46_Data_x46_List_x46_map
  jmp .L52
  .L51:
  call rt_trap_impossible
  .L52:
  .L50:
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefs
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Runtime_x46_irSymbolsOfDef_1]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+32]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-248]
  call vuna_Vuna_x46_Ir_x46_Runtime_x46_irSymbolsOfEntry
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnsupported
vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnsupported:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L53:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L54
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
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Runtime_x46_irRtSupports
  test rax, rax
  je .L56
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L53
  .L56:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  .L57:
  jmp .L55
  .L54:
  cmp qword ptr [rbp-40], 0
  jne .L58
  .L54x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L59
  .L58:
  call rt_trap_impossible
  .L59:
  .L55:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateTarget
vuna_Vuna_x46_Ir_x46_Validate_x46_validateTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_targetSymbols
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_firstUnsupported
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L61
  mov rax, 0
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
  jmp .L62
  .L61:
  cmp qword ptr [rbp-56], 1
  jne .L63
  .L61x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 11
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr2
  .L63:
  call rt_trap_impossible
  .L64:
  .L62:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_irTyArrowArity
vuna_Vuna_x46_Ir_x46_Validate_x46_irTyArrowArity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L65:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L66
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
  call vuna_Vuna_x46_Ir_x46_Validate_x46_irTyArrowArity
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L66:
  mov rax, 0
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkDefArityVsSig
vuna_Vuna_x46_Ir_x46_Validate_x46_checkDefArityVsSig:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L68:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefExtern
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L69
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-32], 0
  jne .L71
  .L69x:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L73
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L74
  .L73:
  cmp qword ptr [rbp-72], 1
  jne .L75
  .L73x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_irTyArrowArity
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_eq_int
  test rax, rax
  je .L77
  mov rax, 1
  jmp .L78x
  .L77:
  xor rax, rax
  mov r11, [rbp-104]
  test r11, r11
  sete al
  .L78:
  test rax, rax
  je .L79
  .L78x:
  mov rax, 0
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
  jmp .L80
  .L79:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call rt_le_int
  test rax, rax
  je .L81
  mov rax, 0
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
  jmp .L82
  .L81:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-104]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-176]
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L82:
  .L80:
  jmp .L76
  .L75:
  call rt_trap_impossible
  .L76:
  .L74:
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_countKeptFlags
vuna_Vuna_x46_Ir_x46_Validate_x46_countKeptFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L83:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L84
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L86
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_countKeptFlags
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L86:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L83
  .L84:
  cmp qword ptr [rbp-32], 0
  jne .L88
  .L84x:
  mov rax, 0
  jmp .L89
  .L88:
  call rt_trap_impossible
  .L89:
  .L85:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorArity
vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorArity:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L90:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSharedCtorShapeOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L91
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L93
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_countKeptFlags
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  cmp rax, [rbp-128]
  jne .L95
  mov rax, 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L96
  .L95:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-152], rax
  mov rsi, [rbp-32]
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L96:
  jmp .L94
  .L93:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-168], rax
  mov rsi, [rbp-32]
  mov rdi, [rbp-168]
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_11]
  mov rsi, rax
  mov rdi, [rbp-168]
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  mov rsi, [rbp-112]
  mov rdi, [rbp-168]
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-168]
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  mov rsi, [rbp-24]
  mov rdi, [rbp-168]
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_13]
  mov rsi, rax
  mov rdi, [rbp-168]
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L94:
  jmp .L92
  .L91:
  cmp qword ptr [rbp-88], 0
  jne .L97
  .L91x:
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-184], rax
  mov rsi, [rbp-32]
  mov rdi, [rbp-184]
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_13]
  mov rsi, rax
  mov rdi, [rbp-184]
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L97:
  call rt_trap_impossible
  .L98:
  .L92:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_anyErasedBinder
vuna_Vuna_x46_Ir_x46_Validate_x46_anyErasedBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L99:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L100
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  test rax, rax
  je .L102
  mov rax, 1
  jmp .L103
  .L102:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L99
  .L103:
  jmp .L101
  .L100:
  cmp qword ptr [rbp-32], 0
  jne .L104
  .L100x:
  mov rax, 0
  jmp .L105
  .L104:
  call rt_trap_impossible
  .L105:
  .L101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_memBinderId
vuna_Vuna_x46_Ir_x46_Validate_x46_memBinderId:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L106:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L107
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
  mov rax, [rdx+16]
  test rax, rax
  je .L109
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L106
  .L109:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov r11, rbx
  mov rdi, [rbp-80]
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L111
  mov rax, 1
  jmp .L112
  .L111:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L106
  .L112:
  .L110:
  jmp .L108
  .L107:
  cmp qword ptr [rbp-40], 0
  jne .L113
  .L107x:
  mov rax, 0
  jmp .L114
  .L113:
  call rt_trap_impossible
  .L114:
  .L108:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderIds
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderIds:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  .L115:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L116
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  test rax, rax
  je .L118
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L115
  .L118:
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_eq_int
  test rax, rax
  je .L120
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L120:
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_memBinderId
  test rax, rax
  je .L122
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L122:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L115
  .L116:
  cmp qword ptr [rbp-32], 0
  jne .L124
  .L116x:
  mov rax, 0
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
  mov qword ptr [rbp-136], 0
  jmp .L125
  .L124:
  call rt_trap_impossible
  .L125:
  .L117:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_tyDeclArityOf
vuna_Vuna_x46_Ir_x46_Validate_x46_tyDeclArityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L126:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L127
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
  cmp qword ptr [rbp-72], 2
  jne .L129
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-80]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L131
  mov rax, [rbp-88]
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
  mov qword ptr [rbp-112], 0
  jmp .L132
  .L131:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L126
  .L132:
  jmp .L130
  .L129:
  cmp qword ptr [rbp-72], 1
  jne .L133
  .L129x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-120]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L135
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L136
  .L135:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L126
  .L136:
  jmp .L134
  .L133:
  cmp qword ptr [rbp-72], 0
  jne .L137
  .L133x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-168]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L139
  mov rax, [rbp-176]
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
  mov qword ptr [rbp-200], 0
  jmp .L140
  .L139:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L126
  .L140:
  jmp .L138
  .L137:
  call rt_trap_impossible
  .L138:
  .L134:
  .L130:
  jmp .L128
  .L127:
  cmp qword ptr [rbp-40], 0
  jne .L141
  .L127x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L142
  .L141:
  call rt_trap_impossible
  .L142:
  .L128:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_listLength
vuna_Vuna_x46_Ir_x46_Validate_x46_listLength:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L143:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L144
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
  call vuna_Vuna_x46_Ir_x46_Validate_x46_listLength
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L144:
  cmp qword ptr [rbp-32], 0
  jne .L146
  .L144x:
  mov rax, 0
  jmp .L147
  .L146:
  call rt_trap_impossible
  .L147:
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn_lam159
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn_lam159:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L148:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 8
  jne .L149
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_tyDeclArityOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L151
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_listLength
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_eq_int
  test rax, rax
  je .L153
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
  .L153:
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_listLength
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L151:
  cmp qword ptr [rbp-80], 0
  jne .L155
  .L151x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
  .L155:
  call rt_trap_impossible
  .L156:
  .L152:
  jmp .L150
  .L149:
  cmp qword ptr [rbp-48], 9
  jne .L157
  .L149x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn
  mov qword ptr [rbp-152], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn_lam159]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L157:
  cmp qword ptr [rbp-48], 7
  jne .L160
  .L157x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-32], rax
  jmp .L148
  .L160:
  cmp qword ptr [rbp-48], 6
  jne .L162
  .L160x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-32], rax
  jmp .L148
  .L162:
  cmp qword ptr [rbp-48], 5
  jne .L164
  .L162x:
  mov rax, 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L165
  .L164:
  cmp qword ptr [rbp-48], 4
  jne .L166
  .L164x:
  mov rax, 0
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
  mov qword ptr [rbp-216], 0
  jmp .L167
  .L166:
  cmp qword ptr [rbp-48], 3
  jne .L168
  .L166x:
  mov rax, 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L169
  .L168:
  cmp qword ptr [rbp-48], 2
  jne .L170
  .L168x:
  mov rax, 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L171
  .L170:
  cmp qword ptr [rbp-48], 1
  jne .L172
  .L170x:
  mov rax, 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  jmp .L173
  .L172:
  cmp qword ptr [rbp-48], 0
  jne .L174
  .L172x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  test rax, rax
  jge .L176
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L176:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L178
  mov rax, 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  jmp .L179
  .L178:
  cmp qword ptr [rbp-296], 1
  jne .L180
  .L178x:
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-272]
  cmp rax, [rbp-320]
  jge .L182
  mov rax, 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  jmp .L183
  .L182:
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-272]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_str_concat
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_str_concat
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_str_concat
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_str_concat
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-352]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L183:
  jmp .L181
  .L180:
  call rt_trap_impossible
  .L181:
  .L179:
  .L177:
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L173:
  .L171:
  .L169:
  .L167:
  .L165:
  .L163:
  .L161:
  .L158:
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn_lam187
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn_lam187:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L184:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L185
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
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn_lam187]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L185:
  cmp qword ptr [rbp-48], 0
  jne .L188
  .L185x:
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L189
  .L188:
  call rt_trap_impossible
  .L189:
  .L186:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L190:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkDefTy
vuna_Vuna_x46_Ir_x46_Validate_x46_checkDefTy:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L191:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L192
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L194
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-24]
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_24]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L194:
  cmp qword ptr [rbp-72], 0
  jne .L196
  .L194x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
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
  jmp .L197
  .L196:
  call rt_trap_impossible
  .L197:
  .L195:
  jmp .L193
  .L192:
  cmp qword ptr [rbp-48], 0
  jne .L198
  .L192x:
  mov rax, 0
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
  jmp .L199
  .L198:
  call rt_trap_impossible
  .L199:
  .L193:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkAppTy_lam203
vuna_Vuna_x46_Ir_x46_Validate_x46_checkAppTy_lam203:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkAppTy
vuna_Vuna_x46_Ir_x46_Validate_x46_checkAppTy:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L200:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L201
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkAppTy_lam203]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L201:
  cmp qword ptr [rbp-40], 0
  jne .L204
  .L201x:
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L204:
  call rt_trap_impossible
  .L205:
  .L202:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkIrTyM
vuna_Vuna_x46_Ir_x46_Validate_x46_checkIrTyM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L206:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L207
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
  .L207:
  cmp qword ptr [rbp-40], 0
  jne .L209
  .L207x:
  mov rax, 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L208:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L211:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L212
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
  .L212:
  cmp qword ptr [rbp-48], 0
  jne .L214
  .L212x:
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-24]
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L214:
  call rt_trap_impossible
  .L215:
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList_lam229
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList_lam229:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L216:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L217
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
  mov rax, [rdx+16]
  test rax, rax
  je .L219
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L221
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L216
  .L221:
  cmp qword ptr [rbp-88], 1
  jne .L223
  .L221x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L223:
  call rt_trap_impossible
  .L224:
  .L222:
  jmp .L220
  .L219:
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L225
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L216
  .L225:
  cmp qword ptr [rbp-128], 1
  jne .L227
  .L225x:
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArity
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList_lam229]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L227:
  call rt_trap_impossible
  .L228:
  .L226:
  .L220:
  jmp .L218
  .L217:
  cmp qword ptr [rbp-40], 0
  jne .L230
  .L217x:
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L231
  .L230:
  call rt_trap_impossible
  .L231:
  .L218:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf_lam233
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf_lam233:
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
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysList
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L232:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderIds
  mov qword ptr [rbp-32], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf_lam233]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys_lam237
vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys_lam237:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys
vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L234:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L235
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBindersOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys_lam237]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L235:
  cmp qword ptr [rbp-40], 0
  jne .L238
  .L235x:
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L239
  .L238:
  call rt_trap_impossible
  .L239:
  .L236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTysM
vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTysM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L240:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L241
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBindersOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf
  .L241:
  cmp qword ptr [rbp-40], 0
  jne .L243
  .L241x:
  mov rax, 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L244
  .L243:
  call rt_trap_impossible
  .L244:
  .L242:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityList
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L245:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListM
vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L246:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L247
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityList
  .L247:
  cmp qword ptr [rbp-40], 0
  jne .L249
  .L247x:
  mov rax, 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  jmp .L250
  .L249:
  call rt_trap_impossible
  .L250:
  .L248:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorTys_lam252
vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorTys_lam252:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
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
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_tyDeclArityOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L253
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L255
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_listLength
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call rt_eq_int
  jmp .L256
  .L255:
  cmp qword ptr [rbp-104], 0
  jne .L257
  mov rax, 1
  jmp .L258
  .L257:
  call rt_trap_impossible
  .L258:
  .L256:
  jmp .L254
  .L253:
  cmp qword ptr [rbp-80], 0
  jne .L259
  mov rax, 1
  jmp .L260
  .L259:
  call rt_trap_impossible
  .L260:
  .L254:
  test rax, rax
  je .L261
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorArity
  .L261:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-144], rax
  mov rsi, [rbp-32]
  mov rdi, [rbp-144]
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_13]
  mov rsi, rax
  mov rdi, [rbp-144]
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L262:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorTys
vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorTys:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L251:
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListM
  mov qword ptr [rbp-64], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorTys_lam252]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam268
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam268:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkIrTyM
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam272
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam272:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTysM
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam271
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam271:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTysM
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam272]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam284
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam284:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTys
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam283
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam283:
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
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam284]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam291
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys
vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L263:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 15
  jne .L264
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-32], rax
  jmp .L263
  .L264:
  cmp qword ptr [rbp-48], 7
  jne .L266
  .L264x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkIrTyM
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam268]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L266:
  cmp qword ptr [rbp-48], 18
  jne .L269
  .L266x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkAltBinderTysM
  mov qword ptr [rbp-152], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam271]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L269:
  cmp qword ptr [rbp-48], 4
  jne .L273
  .L269x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy
  .L273:
  cmp qword ptr [rbp-48], 3
  jne .L275
  .L273x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy
  .L275:
  cmp qword ptr [rbp-48], 2
  jne .L277
  .L275x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_listLength
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r8, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r9, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkCtorTys
  .L277:
  cmp qword ptr [rbp-48], 14
  jne .L279
  .L277x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-368]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkAppTy
  .L279:
  cmp qword ptr [rbp-48], 17
  jne .L281
  .L279x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeTy
  mov qword ptr [rbp-448], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam283]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-464]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L281:
  cmp qword ptr [rbp-48], 12
  jne .L285
  .L281x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-472]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf
  .L285:
  cmp qword ptr [rbp-48], 13
  jne .L287
  .L285x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-496]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_anyErasedBinder
  test rax, rax
  je .L289
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-520]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L289:
  mov rdi, [rbp-24]
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysOf
  mov qword ptr [rbp-528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys_lam291]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, [rbp-544]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L287:
  mov rax, 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  .L288:
  .L286:
  .L282:
  .L280:
  .L278:
  .L276:
  .L274:
  .L270:
  .L267:
  .L265:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork_lam299
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork_lam299:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irChildren
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L292:
  mov rax, [rbp-24]
  test rax, rax
  jg .L293
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L293:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L295
  mov rax, 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L296
  .L295:
  cmp qword ptr [rbp-64], 1
  jne .L297
  .L295x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkNodeBinderTys
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork_lam299]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L297:
  call rt_trap_impossible
  .L298:
  .L296:
  .L294:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam309
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam309:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam304
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam304:
  push rbp
  mov rbp, rsp
  sub rsp, 192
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
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L305
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys
  .L305:
  cmp qword ptr [rbp-64], 1
  jne .L307
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, 8
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_mul
  mov qword ptr [rbp-104], rax
  mov rax, 64
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call rt_add
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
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
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTysWork
  mov qword ptr [rbp-176], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam309]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L307:
  call rt_trap_impossible
  .L308:
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam303
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam303:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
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
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkDefArityVsSig
  mov qword ptr [rbp-56], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam304]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys
vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L300:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L301
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkDefTy
  mov qword ptr [rbp-96], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys_lam303]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L301:
  cmp qword ptr [rbp-48], 0
  jne .L310
  .L301x:
  mov rax, 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L311
  .L310:
  call rt_trap_impossible
  .L311:
  .L302:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots_lam315
vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots_lam315:
  push rbp
  mov rbp, rsp
  sub rsp, 48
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
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots
vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L312:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L313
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
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
  mov qword ptr [rbp-144], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots_lam315]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L313:
  cmp qword ptr [rbp-56], 0
  jne .L316
  .L313x:
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L317
  .L316:
  call rt_trap_impossible
  .L317:
  .L314:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclSlots
vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclSlots:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L318:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L319
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityIn
  .L319:
  cmp qword ptr [rbp-40], 1
  jne .L321
  .L319x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkTyArityListIn
  .L321:
  cmp qword ptr [rbp-40], 0
  jne .L323
  .L321x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclCtorSlots
  .L323:
  call rt_trap_impossible
  .L324:
  .L322:
  .L320:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo_lam328
vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo_lam328:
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
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo
vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L325:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L326
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkDeclSlots
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo_lam328]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L326:
  cmp qword ptr [rbp-40], 0
  jne .L329
  .L326x:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L327:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDecls
vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L331:
  mov rdi, [rbp-16]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDeclsGo
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_scopedFuelOf
vuna_Vuna_x46_Ir_x46_Validate_x46_scopedFuelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L332:
  mov rax, 8
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_mul
  mov qword ptr [rbp-40], rax
  mov rax, 64
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_maybeAlts
vuna_Vuna_x46_Ir_x46_Validate_x46_maybeAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L333:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L334
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  jmp .L335
  .L334:
  cmp qword ptr [rbp-32], 0
  jne .L336
  .L334x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  jmp .L337
  .L336:
  call rt_trap_impossible
  .L337:
  .L335:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_altWork
vuna_Vuna_x46_Ir_x46_Validate_x46_altWork:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L338:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L339
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBindersOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irAltBodyOf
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_altWork
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L340
  .L339:
  cmp qword ptr [rbp-40], 0
  jne .L341
  .L339x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L342
  .L341:
  call rt_trap_impossible
  .L342:
  .L340:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam364
vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam364:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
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
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam381
vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam381:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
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
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam384
vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam384:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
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
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam389
vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam389:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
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
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren
vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren:
  push rbp
  mov rbp, rsp
  sub rsp, 1504
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L343:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 11
  jne .L344
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L345
  .L344:
  cmp qword ptr [rbp-40], 10
  jne .L346
  .L344x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  jmp .L347
  .L346:
  cmp qword ptr [rbp-40], 9
  jne .L348
  .L346x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  jmp .L349
  .L348:
  cmp qword ptr [rbp-40], 8
  jne .L350
  .L348x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  jmp .L351
  .L350:
  cmp qword ptr [rbp-40], 5
  jne .L352
  .L350x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  jmp .L353
  .L352:
  cmp qword ptr [rbp-40], 1
  jne .L354
  .L352x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  jmp .L355
  .L354:
  cmp qword ptr [rbp-40], 0
  jne .L356
  .L354x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  jmp .L357
  .L356:
  cmp qword ptr [rbp-40], 15
  jne .L358
  .L356x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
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
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  jmp .L359
  .L358:
  cmp qword ptr [rbp-40], 20
  jne .L360
  .L358x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-288], rax
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  jmp .L361
  .L360:
  cmp qword ptr [rbp-40], 19
  jne .L362
  .L360x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam364]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L362:
  cmp qword ptr [rbp-40], 18
  jne .L365
  .L362x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-416], rax
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-368]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_maybeAlts
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_altWork
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-376]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_maybeAlts
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_altWork
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-384]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_maybeAlts
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_altWork
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-520]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-528]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-536]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L365:
  cmp qword ptr [rbp-40], 17
  jne .L367
  .L365x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-568]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_altWork
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  jmp .L368
  .L367:
  cmp qword ptr [rbp-40], 16
  jne .L369
  .L367x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-728]
  mov qword ptr [rdx], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-736], rax
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-760]
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-776]
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-792]
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  jmp .L370
  .L369:
  cmp qword ptr [rbp-40], 14
  jne .L371
  .L369x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-840]
  mov qword ptr [rdx], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-880], rax
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rdx], 0
  mov rax, [rbp-888]
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-904]
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-920]
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-920]
  jmp .L372
  .L371:
  cmp qword ptr [rbp-40], 13
  jne .L373
  .L371x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-976], rax
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-984]
  mov qword ptr [rdx], 0
  mov rax, [rbp-984]
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1000]
  jmp .L374
  .L373:
  cmp qword ptr [rbp-40], 12
  jne .L375
  .L373x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1008]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1088], rax
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1128]
  jmp .L376
  .L375:
  cmp qword ptr [rbp-40], 7
  jne .L377
  .L375x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1184], rax
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-1208]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1208]
  jmp .L378
  .L377:
  cmp qword ptr [rbp-40], 6
  jne .L379
  .L377x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam381]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1240]
  mov rsi, [rbp-1248]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L379:
  cmp qword ptr [rbp-40], 4
  jne .L382
  .L379x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam384]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1328]
  mov rsi, [rbp-1336]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1352]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1352]
  jmp .L383
  .L382:
  cmp qword ptr [rbp-40], 3
  jne .L385
  .L382x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1392]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1416], rax
  call rt_alloc16
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-1424]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, [rbp-1440]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1416]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  jmp .L386
  .L385:
  cmp qword ptr [rbp-40], 2
  jne .L387
  .L385x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren_lam389]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1496], rax
  mov rdi, [rbp-1488]
  mov rsi, [rbp-1496]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L387:
  call rt_trap_impossible
  .L388:
  .L386:
  .L383:
  .L380:
  .L378:
  .L376:
  .L374:
  .L372:
  .L370:
  .L368:
  .L366:
  .L363:
  .L361:
  .L359:
  .L357:
  .L355:
  .L353:
  .L351:
  .L349:
  .L347:
  .L345:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_sameBinder
vuna_Vuna_x46_Ir_x46_Validate_x46_sameBinder:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_sameBinderId_2]
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_memBinder
vuna_Vuna_x46_Ir_x46_Validate_x46_memBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L390:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L391
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  test rax, rax
  je .L393
  mov rax, 1
  jmp .L394
  .L393:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L390
  .L394:
  jmp .L392
  .L391:
  cmp qword ptr [rbp-40], 0
  jne .L395
  .L391x:
  mov rax, 0
  jmp .L396
  .L395:
  call rt_trap_impossible
  .L396:
  .L392:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedWork
vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedWork:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L397:
  mov rax, rbx
  test rax, rax
  jg .L398
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L398:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L400
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L402
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  test rax, rax
  je .L404
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L404:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_memBinder
  test rax, rax
  je .L406
  sub rbx, 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  jmp .L397
  .L406:
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L402:
  sub rbx, 1
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_scopedChildren
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-24], rax
  jmp .L397
  .L403:
  jmp .L401
  .L400:
  cmp qword ptr [rbp-56], 0
  jne .L408
  .L400x:
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  jmp .L409
  .L408:
  call rt_trap_impossible
  .L409:
  .L401:
  .L399:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs_lam417
vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs_lam417:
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
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs
vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L410:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L411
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
  jne .L413
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L410
  .L413:
  cmp qword ptr [rbp-64], 1
  jne .L415
  .L413x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_scopedFuelOf
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  call rt_add
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedWork
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs_lam417]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L415:
  call rt_trap_impossible
  .L416:
  .L414:
  jmp .L412
  .L411:
  cmp qword ptr [rbp-32], 0
  jne .L418
  .L411x:
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L419
  .L418:
  call rt_trap_impossible
  .L419:
  .L412:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedUnit
vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L420:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedDefs
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam426
vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam426:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkBinderTys
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam425
vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam425:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_validateTyDecls
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam426]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam424
vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam424:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkScopedUnit
  mov qword ptr [rbp-48], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam425]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam423
vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam423:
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
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Runtime_x46_irSymbolsOfUnit
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkSymbolRefs
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam424]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam422
vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam422:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Validate_x46_checkGroupOrder
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam423]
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
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit
vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L421:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_checkUniqueDefNames
  mov qword ptr [rbp-96], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit_lam422]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Ir_x46_Validate_x46_validateProgram
vuna_Vuna_x46_Ir_x46_Validate_x46_validateProgram:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L427:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irGroupDefs_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L428
  mov rdi, [rbp-48]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit
  .L428:
  cmp qword ptr [rbp-104], 1
  jne .L430
  .L428x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-152]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L432
  mov rdi, [rbp-48]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Validate_x46_validateUnit
  .L432:
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rsi, [rdx+8]
  mov rdi, [rbp-160]
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_13]
  mov rsi, rax
  mov rdi, [rbp-160]
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L430:
  call rt_trap_impossible
  .L431:
  .L429:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
