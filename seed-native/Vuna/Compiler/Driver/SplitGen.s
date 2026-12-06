.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 3
  .ascii ".ml"
.Llit_1:
  .quad 14
  .ascii "Vuna.Compiler."
.Llit_2:
  .quad 5
  .ascii "Base."
.Llit_3:
  .quad 2
  .ascii "B."
.Llit_4:
  .quad 0
  .ascii ""
.Llit_5:
  .quad 52
  .ascii "open Vuna_runtime\012let () = dt_record_backtrace true\012"
.Llit_6:
  .quad 26
  .ascii " references unknown unit `"
.Llit_7:
  .quad 1
  .ascii "`"
.Llit_8:
  .quad 12
  .ascii "split unit `"
.Llit_9:
  .quad 28
  .ascii "` is not in the module order"
.Llit_10:
  .quad 66
  .ascii "split unit name collides with another module (codegen unit naming)"
.Llit_11:
  .quad 60
  .ascii "split dependency graph has a cycle (unit order is not a DAG)"
.Llit_12:
  .quad 8
  .ascii "__direct"
.Llit_13:
  .quad 7
  .ascii "module "
.Llit_14:
  .quad 11
  .ascii " declares `"
.Llit_15:
  .quad 23
  .ascii "` whose module prefix `"
.Llit_16:
  .quad 64
  .ascii "` is not a known module (codegen requires Loader-resolved decls)"
.Llit_17:
  .quad 37
  .ascii " has an unresolved declaration name `"
.Llit_18:
  .quad 42
  .ascii "` (codegen requires Loader-resolved decls)"
.Llit_19:
  .quad 5
  .ascii "type\011"
.Llit_20:
  .quad 6
  .ascii "value\011"
.Llit_21:
  .quad 35
  .ascii "entry declaration has an empty name"
.Llit_22:
  .quad 29
  .ascii "duplicate entry declaration `"
.Llit_23:
  .quad 19
  .ascii "entry declaration `"
.Llit_24:
  .quad 46
  .ascii "` is neither bare nor under the entry module `"
.Llit_25:
  .quad 1
  .ascii "/"
.Llit_26:
  .quad 1
  .ascii " "
.Llit_27:
  .quad 1
  .ascii "\012"
.Llit_28:
  .quad 16
  .ascii "/.codegen-reuse/"
.Llit_29:
  .quad 5
  .ascii ".meta"
.Llit_30:
  .quad 29
  .ascii "Vuna.Compiler.Driver.SplitGen"
.Llit_31:
  .quad 18
  .ascii "codegen-reuse hit="
.Llit_32:
  .quad 18
  .ascii "codegen-reuse gen="
.Llit_33:
  .quad 7
  .ascii "Main.ml"
.Llit_34:
  .quad 15
  .ascii "cg-deflocs-done"
.Llit_35:
  .quad 17
  .ascii "cg-splitmeta-done"
.Llit_36:
  .quad 13
  .ascii "cg-splitstart"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitPathOfModule
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitPathOfModule:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinSlashes
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_compilerPkgPrefix
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_compilerPkgPrefix:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_basePkgPrefix
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_basePkgPrefix:
  lea rax, [rip + .Llit_2]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitPathOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitPathOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_compilerPkgPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L2
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_compilerPkgPrefix]
  call rt_str_length
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_compilerPkgPrefix]
  call rt_str_length
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
  .L2:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_basePkgPrefix]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L4
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_basePkgPrefix]
  call rt_str_length
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_basePkgPrefix]
  call rt_str_length
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, rax
  call rt_str_substring
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L4:
  mov rax, [rbp-16]
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L6:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitPathOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_sanitizeName
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_locRowName
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_locRowName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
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
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_modulePrefixOfName
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L9
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  .L9:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mainInitPrologue
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mainInitPrologue:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_ownerTblOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_ownerTblOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L11:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defBucketsGo
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defBucketsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L12:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L13
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L15
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-112], 0
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_4]
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L16:
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, rax
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L19
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  jmp .L20
  .L19:
  cmp qword ptr [rbp-144], 0
  jne .L21
  .L19x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L22
  .L21:
  call rt_trap_impossible
  .L22:
  .L20:
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, [rbp-224]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-32], rax
  jmp .L12
  .L13:
  cmp qword ptr [rbp-48], 0
  jne .L23
  .L13x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defBucketsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defBucketsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defBucketsGo
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dataBucketsGo
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dataBucketsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L26:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L27
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L29
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  jmp .L30
  .L29:
  cmp qword ptr [rbp-112], 0
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_4]
  jmp .L32
  .L31:
  call rt_trap_impossible
  .L32:
  .L30:
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, rax
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L33
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  jmp .L34
  .L33:
  cmp qword ptr [rbp-144], 0
  jne .L35
  .L33x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L34:
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, [rbp-224]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-32], rax
  jmp .L26
  .L27:
  cmp qword ptr [rbp-48], 0
  jne .L37
  .L27x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L38
  .L37:
  call rt_trap_impossible
  .L38:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dataBucketsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dataBucketsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dataBucketsGo
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_knownUnit
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_knownUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L40:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDepsKnown
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDepsKnown:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L41:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L42
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_knownUnit
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L44
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L44:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_knownUnit
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L46
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L46:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L41
  .L42:
  cmp qword ptr [rbp-48], 0
  jne .L48
  .L42x:
  mov rax, 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L49
  .L48:
  call rt_trap_impossible
  .L49:
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_depsInOrder_lam51
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_depsInOrder_lam51:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov rsi, [rbp-16]
  call rt_str_eq
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L52
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L52:
  mov rax, 0
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_depsInOrder
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_depsInOrder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L50:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_depsInOrder_lam51]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf_lam55
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf_lam55:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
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
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_depsInOrder
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L54:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDepsKnown
  mov qword ptr [rbp-40], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf_lam55]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_uniqueSplitNames
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_uniqueSplitNames:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L57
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
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L59
  mov rax, 0
  jmp .L60
  .L59:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L56
  .L60:
  jmp .L58
  .L57:
  cmp qword ptr [rbp-40], 0
  jne .L61
  .L57x:
  mov rax, 1
  jmp .L62
  .L61:
  call rt_trap_impossible
  .L62:
  .L58:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkSplitNames
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkSplitNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_uniqueSplitNames
  test rax, rax
  je .L64
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L65
  .L64:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkSplitAcyclic
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkSplitAcyclic:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L66:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitGraphAcyclic
  test rax, rax
  je .L67
  mov rax, 0
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L68
  .L67:
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L68:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityTblOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityTblOf:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L69:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L70
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityTblOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwGlobalTyOf
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L72
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityOfTy
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L74
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L74:
  cmp qword ptr [rbp-120], 0
  jne .L76
  .L74x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L77
  .L76:
  call rt_trap_impossible
  .L77:
  .L75:
  jmp .L73
  .L72:
  cmp qword ptr [rbp-96], 0
  jne .L78
  .L72x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L79
  .L78:
  call rt_trap_impossible
  .L79:
  .L73:
  jmp .L71
  .L70:
  cmp qword ptr [rbp-40], 0
  jne .L80
  .L70x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList
  .L80:
  call rt_trap_impossible
  .L81:
  .L71:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityOfDefList
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityOfDefList:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L83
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L85
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityOfTy
  .L85:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L82
  .L83:
  cmp qword ptr [rbp-40], 0
  jne .L87
  .L83x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L84:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L89:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-32]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L90
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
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
  jmp .L91
  .L90:
  cmp qword ptr [rbp-48], 0
  jne .L92
  .L90x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityOfDefList
  .L92:
  call rt_trap_impossible
  .L93:
  .L91:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_directPairOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_directPairOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L94:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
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
  jne .L95
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  test rax, rax
  jle .L97
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L98
  .L97:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L98:
  jmp .L96
  .L95:
  cmp qword ptr [rbp-72], 0
  jne .L99
  .L95x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L96:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defsOfUnit
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defsOfUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L101:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L102
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  jmp .L103
  .L102:
  cmp qword ptr [rbp-80], 0
  jne .L104
  .L102x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L105
  .L104:
  call rt_trap_impossible
  .L105:
  .L103:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_datasOfUnit
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_datasOfUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L106:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L107
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  jmp .L108
  .L107:
  cmp qword ptr [rbp-80], 0
  jne .L109
  .L107x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit_lam112
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit_lam112:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L111:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit_lam112_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclName
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L113:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L114
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_modulePrefixOfName
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L116
  mov rax, 0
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
  jmp .L117
  .L116:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_14]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_modulePrefixOfName
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L117:
  jmp .L115
  .L114:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_17]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames_lam121
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames_lam121:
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
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L118:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L119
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
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclName
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames_lam121]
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
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L119:
  cmp qword ptr [rbp-48], 0
  jne .L122
  .L119x:
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L123
  .L122:
  call rt_trap_impossible
  .L123:
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls_lam127
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls_lam127:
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
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L124:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L125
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
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_unitOwnerName
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_unitOwnerDeclNames
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDeclNames
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls_lam127]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L125:
  cmp qword ptr [rbp-40], 0
  jne .L128
  .L125x:
  mov rax, 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  .L126:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L130:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L131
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
  cmp qword ptr [rbp-64], 3
  jne .L133
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L134
  .L133:
  cmp qword ptr [rbp-64], 2
  jne .L135
  .L133x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L136
  .L135:
  cmp qword ptr [rbp-64], 0
  jne .L137
  .L135x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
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
  mov rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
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
  jmp .L138
  .L137:
  cmp qword ptr [rbp-64], 5
  jne .L139
  .L137x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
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
  mov rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L140
  .L139:
  cmp qword ptr [rbp-64], 6
  jne .L141
  .L139x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  jmp .L142
  .L141:
  cmp qword ptr [rbp-64], 4
  jne .L143
  .L141x:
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
  jmp .L130
  .L143:
  cmp qword ptr [rbp-64], 1
  jne .L145
  .L143x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L130
  .L145:
  cmp qword ptr [rbp-64], 7
  jne .L147
  .L145x:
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
  jmp .L130
  .L147:
  call rt_trap_impossible
  .L148:
  .L146:
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  jmp .L132
  .L131:
  cmp qword ptr [rbp-32], 0
  jne .L149
  .L131x:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L150
  .L149:
  call rt_trap_impossible
  .L150:
  .L132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclKey
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L151:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  test rax, rax
  je .L152
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L152:
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclName
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclName:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L154:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclKey
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L155
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L155:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L157
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_modulePrefixOfName
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L159
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L161
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L161:
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L162:
  jmp .L160
  .L159:
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-120], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_24]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L160:
  jmp .L158
  .L157:
  mov rdi, [rbp-40]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L163
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L163:
  mov rax, 0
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
  .L164:
  .L158:
  .L156:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo_lam168
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo_lam168:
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
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclKey
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L165:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L166
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclName
  mov qword ptr [rbp-64], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo_lam168]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L166:
  cmp qword ptr [rbp-40], 0
  jne .L169
  .L166x:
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
  mov qword ptr [rbp-96], 0
  jmp .L170
  .L169:
  call rt_trap_impossible
  .L170:
  .L167:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDecls
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L171:
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryDeclIdentities
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDeclsGo
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners_lam175
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners_lam175:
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
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_splitDefOwnerOf
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners_lam175]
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
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L173:
  cmp qword ptr [rbp-40], 0
  jne .L176
  .L173x:
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L177
  .L176:
  call rt_trap_impossible
  .L177:
  .L174:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners_lam181
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners_lam181:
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
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L178:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L179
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
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_splitDataOwnerOf
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners_lam181]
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
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L179:
  cmp qword ptr [rbp-40], 0
  jne .L182
  .L179x:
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
  mov qword ptr [rbp-96], 0
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  .L180:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam187
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam187:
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
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDataOwners
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam186
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam186:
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
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkDefOwners
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam187]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam185
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam185:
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
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkEntryDecls
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam186]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L184:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkModuleDecls
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules_lam185]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitLocPath
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitLocPath:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L188:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_locationPathUnder
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInText
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L189:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L190
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_String_x46_contains
  test rax, rax
  je .L192
  mov rax, 1
  jmp .L193
  .L192:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L189
  .L193:
  jmp .L191
  .L190:
  cmp qword ptr [rbp-40], 0
  jne .L194
  .L190x:
  mov rax, 0
  jmp .L195
  .L194:
  call rt_trap_impossible
  .L195:
  .L191:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInTexts
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInTexts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L197
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInText
  test rax, rax
  je .L199
  mov rax, 1
  jmp .L200
  .L199:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L196
  .L200:
  jmp .L198
  .L197:
  cmp qword ptr [rbp-40], 0
  jne .L201
  .L197x:
  mov rax, 0
  jmp .L202
  .L201:
  call rt_trap_impossible
  .L202:
  .L198:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dtRuntimeFor
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dtRuntimeFor:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L203:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+64]
  test rax, rax
  je .L204
  mov rax, 1
  jmp .L205
  .L204:
  mov rax, [rbp-24]
  .L205:
  mov qword ptr [rbp-120], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtStrHelperNames]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInTexts
  mov qword ptr [rbp-128], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtArrHelperNames]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInTexts
  mov qword ptr [rbp-136], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtBufHelperNames]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_helperInTexts
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtRuntimeWith
  add rsp, 32
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryIsActionM
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryIsActionM:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L206:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L207
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_irEntryIsActionOf
  .L207:
  cmp qword ptr [rbp-32], 0
  jne .L209
  .L207x:
  mov rax, 0
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L208:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_reuseKeyOf
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_reuseKeyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L211:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L212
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
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L214
  mov rax, [rbp-80]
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
  jmp .L215
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L211
  .L215:
  jmp .L213
  .L212:
  cmp qword ptr [rbp-40], 0
  jne .L216
  .L212x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L217
  .L216:
  call rt_trap_impossible
  .L217:
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam222
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam222:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam234
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam234:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam238
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam238:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam240
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam240:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  mov rsi, rax
  call rt_str_neq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam241
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam241:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam239
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam239:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam240_1]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam241]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam243
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam243:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L244
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L245
  .L244:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L245:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam242
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam242:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam243]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L246
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L247
  .L246:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L247:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam235
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam235:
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
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L236
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam238_2]
  jmp .L237
  .L236:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  mov qword ptr [rbp-96], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam239]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam242]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L237:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam249
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam249:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L250
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L251
  .L250:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L251:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam248
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam248:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam249]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L252
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L253
  .L252:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L253:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam254
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam254:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam255
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam255:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam256
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam256:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam257
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam257:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam223
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam223:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L224
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L226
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
  jne .L228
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
  jne .L230
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  call rt_str_neq
  test rax, rax
  je .L232
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam234_2]
  jmp .L233
  .L232:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-216]
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  mov rsi, [rbp-152]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-232], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam235]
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
  mov rax, [rbp-120]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L233:
  jmp .L231
  .L230:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam254_2]
  .L231:
  jmp .L229
  .L228:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam255_2]
  .L229:
  jmp .L227
  .L226:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam256_2]
  .L227:
  jmp .L225
  .L224:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam257_2]
  .L225:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam259
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam259:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L260
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L261
  .L260:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L261:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam258
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam258:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam259]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L262
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L263
  .L262:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L263:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam219
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam219:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L220
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam222_2]
  jmp .L221
  .L220:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam223]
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
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam258]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L221:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam265
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam265:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L266
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L267
  .L266:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L267:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam264
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam264:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam265]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L268
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L269
  .L268:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L218:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_28]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsi, [rbp-40]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_29]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam219]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-88], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile_lam264]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam275
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam275:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam280
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam280:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam291
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam294
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam294:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam288
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam288:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L289
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam291]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L290
  .L289:
  cmp qword ptr [rbp-40], 0
  jne .L292
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam294]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L293
  .L292:
  call rt_trap_impossible
  .L293:
  .L290:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam296
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam296:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L297
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L298
  .L297:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam295
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam295:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam296]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L299
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L300
  .L299:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L300:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam309
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam309:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam316
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam316:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam322
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam322:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam327
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam327:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam330
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam330:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam319
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam319:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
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
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L320
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam322]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L321
  .L320:
  cmp qword ptr [rbp-64], 0
  jne .L323
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_unitPartsDeps
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L325
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam327]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L326
  .L325:
  cmp qword ptr [rbp-136], 0
  jne .L328
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitPathOfModule
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_genUnitText
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam330]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L329
  .L328:
  call rt_trap_impossible
  .L329:
  .L326:
  jmp .L324
  .L323:
  call rt_trap_impossible
  .L324:
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam332
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam332:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L333
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L334
  .L333:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam331
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam331:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam332]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L335
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L336
  .L335:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L336:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam283
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam283:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-152], 0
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
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L284
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, 2
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call rt_log_on
  test rax, rax
  je .L286
  mov rax, 2
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call rt_log_emit
  jmp .L287
  .L286:
  mov rax, 0
  .L287:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam288]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam295]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L285
  .L284:
  cmp qword ptr [rbp-80], 0
  jne .L301
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Maybe_x46_isJust
  test rax, rax
  je .L303
  mov rax, 2
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call rt_log_on
  test rax, rax
  je .L305
  mov rax, 2
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call rt_log_emit
  jmp .L306
  .L305:
  mov rax, 0
  .L306:
  jmp .L304
  .L303:
  mov rax, 0
  .L304:
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_datasOfUnit
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defsOfUnit
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwEnvWithUnit
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Program_x46_lowerUnitCheckedFrom
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L307
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam309]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L308
  .L307:
  cmp qword ptr [rbp-312], 0
  jne .L310
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor_3]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L312
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r11, [rdi]
  call r11
  jmp .L313
  .L312:
  mov rax, [rbp-368]
  push rax
  mov rax, [rbp-360]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-344]
  call rt_apply
  add rsp, 16
  .L313:
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Ir_x46_Direct_x46_directUnit
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+72]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwEnvShared
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rcx, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_genUnitPartsWith
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L314
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam316]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L315
  .L314:
  cmp qword ptr [rbp-496], 0
  jne .L317
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles
  mov qword ptr [rbp-528], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam319]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam331]
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L315:
  jmp .L311
  .L310:
  call rt_trap_impossible
  .L311:
  .L308:
  jmp .L302
  .L301:
  call rt_trap_impossible
  .L302:
  .L285:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam338
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam338:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L339
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r11, [rdi]
  call r11
  jmp .L340
  .L339:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L340:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam337
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam337:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam338]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L341
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r11, [rdi]
  call r11
  jmp .L342
  .L341:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L342:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam345
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam345:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L270:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L271
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_unitOwnerName
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L273
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam275_2]
  jmp .L274
  .L273:
  cmp qword ptr [rbp-104], 1
  jne .L276
  .L273x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_reuseKeyOf
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L278
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam280_2]
  jmp .L279
  .L278:
  cmp qword ptr [rbp-152], 1
  jne .L281
  .L278x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_readReuseFile
  jmp .L282
  .L281:
  call rt_trap_impossible
  .L282:
  .L279:
  jmp .L277
  .L276:
  call rt_trap_impossible
  .L277:
  .L274:
  mov qword ptr [rbp-168], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam283]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam337]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L272
  .L271:
  cmp qword ptr [rbp-56], 0
  jne .L343
  .L271x:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles_lam345_2]
  jmp .L344
  .L343:
  call rt_trap_impossible
  .L344:
  .L272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam349
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam349:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam356
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam356:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam361
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam361:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam366
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam366:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam371
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam371:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam376
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam376:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam379
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam379:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile:
  push rbp
  mov rbp, rsp
  sub rsp, 720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L346:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defsOfUnit
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_datasOfUnit
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwEnvWithUnit
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Program_x46_lowerUnitCheckedFrom
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L347
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam349]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L348
  .L347:
  cmp qword ptr [rbp-152], 0
  jne .L350
  .L347x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effPredFor_3]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L352
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rdi, [rbp-184]
  mov r11, [rdi]
  call r11
  jmp .L353
  .L352:
  mov rax, [rbp-208]
  push rax
  mov rax, [rbp-200]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-184]
  call rt_apply
  add rsp, 16
  .L353:
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Direct_x46_directUnit
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Entry_x46_lowerEntryOf
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L354
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam356]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L355
  .L354:
  cmp qword ptr [rbp-264], 0
  jne .L357
  .L354x:
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L359
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam361]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L360
  .L359:
  cmp qword ptr [rbp-304], 1
  jne .L362
  .L359x:
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwEnvShared
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov rdx, [rbp-376]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_genUnitPartsWith
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L364
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam366]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L365
  .L364:
  cmp qword ptr [rbp-400], 0
  jne .L367
  .L364x:
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwEnvShared
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_mkGenStWith
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_genEntryHook
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L369
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam371]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L370
  .L369:
  cmp qword ptr [rbp-496], 0
  jne .L372
  .L369x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-424]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_unitPartsDeps
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-520]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-568], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-576], rax
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitDepsOf
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L374
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam376]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L375
  .L374:
  cmp qword ptr [rbp-632], 0
  jne .L377
  .L374x:
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-664], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitPathOfModule
  mov qword ptr [rbp-672], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mainInitPrologue]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-424]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_genUnitText
  mov rsi, rax
  mov rdi, [rbp-680]
  call rt_str_concat
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-520]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov rsi, rax
  mov rdi, [rbp-680]
  call rt_str_concat
  mov qword ptr [rbp-680], rax
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile_lam379]
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L378
  .L377:
  call rt_trap_impossible
  .L378:
  .L375:
  jmp .L373
  .L372:
  call rt_trap_impossible
  .L373:
  .L370:
  jmp .L368
  .L367:
  call rt_trap_impossible
  .L368:
  .L365:
  jmp .L363
  .L362:
  call rt_trap_impossible
  .L363:
  .L360:
  jmp .L358
  .L357:
  call rt_trap_impossible
  .L358:
  .L355:
  jmp .L351
  .L350:
  call rt_trap_impossible
  .L351:
  .L348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_directPairOf
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_directPairOf:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_directPairOf
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam383
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam383:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_unitOwnerName
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam387
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam387:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam395
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam395:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitUnitOfFile
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L396
  mov rax, 1
  jmp .L397
  .L396:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitUnitOfFile
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L397:
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam398
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam398:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_locRowName
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam399
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam399:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitUnitOfFile
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L400
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitPath
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitDeps
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L401
  .L400:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitUnitOfFile
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L402
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitName
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitPath
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitDeps
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L403
  .L402:
  mov rax, [rbp-32]
  .L403:
  .L401:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam412
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam412:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam390
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam390:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L391
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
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
  jmp .L392
  .L391:
  cmp qword ptr [rbp-72], 0
  jne .L393
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-216], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-304], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-312], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitUnitOfFile
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-424], rax
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_pruneSplitFiles
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitUnitOfFile_1]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-528], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_Split_x46_splitText_1]
  mov qword ptr [rbp-536], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam395_1]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dtRuntimeFor
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam398]
  mov rdx, [rbp-584]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-616], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_unitOfLocName_1]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-624]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocTable
  mov qword ptr [rbp-640], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Term_x46_dtDefLocsUnit
  mov qword ptr [rbp-648], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-656], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam399]
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkSplitNames
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 1
  jne .L404
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L405
  .L404:
  cmp qword ptr [rbp-696], 0
  jne .L406
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov rdi, [rbp-680]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkSplitAcyclic
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  cmp qword ptr [rbp-744], 1
  jne .L408
  mov rdx, [rbp-736]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L409
  .L408:
  cmp qword ptr [rbp-744], 0
  jne .L410
  mov rdx, [rbp-736]
  mov rax, [rdx+8]
  mov rax, [rbp-680]
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L411
  .L410:
  call rt_trap_impossible
  .L411:
  .L409:
  jmp .L407
  .L406:
  call rt_trap_impossible
  .L407:
  .L405:
  jmp .L394
  .L393:
  call rt_trap_impossible
  .L394:
  .L392:
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam412]
  mov rdx, [rbp-808]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam414
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam414:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L415
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L416
  .L415:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L416:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam413
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam413:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam414]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L417
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L418
  .L417:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L418:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam384
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam384:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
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
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L385
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam387]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L386
  .L385:
  cmp qword ptr [rbp-80], 0
  jne .L388
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitMainFile
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam390]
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
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam413]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L389
  .L388:
  call rt_trap_impossible
  .L389:
  .L386:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam420
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam420:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L421
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L422
  .L421:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L422:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam419
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam419:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam420]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L423
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L424
  .L423:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L424:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners:
  push rbp
  mov rbp, rsp
  sub rsp, 512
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
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp+64]
  mov qword ptr [rbp-112], rax
  .L380:
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_effArityTblOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_directPairOf_2]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L381
  mov rsi, [rbp-144]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L382
  .L381:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L382:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_ownerTblOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_ownerTblOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_unitTblOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_mapToUnit
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Decl_x46_unitTblOf
  mov qword ptr [rbp-224], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_runtimeUnit]
  mov qword ptr [rbp-232], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Ocaml_x46_UnitGen_x46_deflocsUnit]
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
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
  mov rax, [rbp-232]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam383_1]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-320], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_defBucketsOf
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_dataBucketsOf
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-456], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rdx, [rbp-112]
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitModuleFiles
  mov qword ptr [rbp-480], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-488], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam384]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+56], rax
  mov qword ptr [rbp-496], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners_lam419]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-480]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam428
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam428:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam433
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam433:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam438
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam438:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked:
  push rbp
  mov rbp, rsp
  sub rsp, 336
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
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp+64]
  mov qword ptr [rbp-112], rax
  .L425:
  mov rdi, [rbp-72]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_checkResolvedModules
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L426
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam428]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L427
  .L426:
  cmp qword ptr [rbp-128], 0
  jne .L429
  .L426x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdi, [rbp-72]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_nameOwnerPairsOfDefs
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L431
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam433]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L432
  .L431:
  cmp qword ptr [rbp-168], 0
  jne .L434
  .L431x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_nameOwnerPairsOfDatas
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L436
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked_lam438]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L437
  .L436:
  cmp qword ptr [rbp-208], 0
  jne .L439
  .L436x:
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp+24], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp+40], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp+56], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp+64], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rcx, [rbp-264]
  mov r8, [rbp-272]
  mov r9, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitWithOwners
  .L439:
  call rt_trap_impossible
  .L440:
  .L437:
  jmp .L435
  .L434:
  call rt_trap_impossible
  .L435:
  .L432:
  jmp .L430
  .L429:
  call rt_trap_impossible
  .L430:
  .L427:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramFiles_lam444
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramFiles_lam444:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramFiles
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramFiles:
  push rbp
  mov rbp, rsp
  sub rsp, 256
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
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp+64]
  mov qword ptr [rbp-112], rax
  .L441:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Program_x46_checkProgramOf
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L442
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramFiles_lam444]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L443
  .L442:
  cmp qword ptr [rbp-128], 0
  jne .L445
  .L442x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp+24], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp+40], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp+56], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp+64], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov r9, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramChecked
  .L445:
  call rt_trap_impossible
  .L446:
  .L443:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_lam450
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_lam450:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_lam455
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_lam455:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitLocPath
vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitLocPath:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitLocPath
.globl vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram
vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram:
  push rbp
  mov rbp, rsp
  sub rsp, 608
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
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L447:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDefs
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_eraseDefs
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L448
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_lam450]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L449
  .L448:
  cmp qword ptr [rbp-104], 0
  jne .L451
  .L448x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Entry_x46_lowerEntryOf
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L453
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_generateDtSplitProgram_lam455]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L454
  .L453:
  cmp qword ptr [rbp-168], 0
  jne .L456
  .L453x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_entryIsActionM
  mov qword ptr [rbp-200], rax
  mov rax, 2
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L458
  mov rax, 2
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov rdx, rax
  call rt_log_emit
  jmp .L459
  .L458:
  mov rax, 0
  .L459:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_rtDatasOf
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDefs
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGlobals
  mov qword ptr [rbp-304], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_entryOwner]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitUnitOfModule
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, [rbp-288]
  mov rcx, [rbp-296]
  mov r8, [rbp-304]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_mkLwEnvFromErased
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_runtimeDefsOf
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lwEnvShared
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_Owner_x46_splitMetaOf
  mov qword ptr [rbp-344], rax
  mov rax, 2
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L460
  mov rax, 2
  mov qword ptr [rbp-368], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov rdx, rax
  call rt_log_emit
  jmp .L461
  .L460:
  mov rax, 0
  .L461:
  mov rax, [rbp-336]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-424], rax
  mov rax, 2
  mov qword ptr [rbp-432], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L462
  mov rax, 2
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov rdx, rax
  call rt_log_emit
  jmp .L463
  .L462:
  mov rax, 0
  .L463:
  mov rax, [rbp-16]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-536], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitLocPath_3]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L464
  mov rsi, [rbp-552]
  mov rdx, [rbp-560]
  mov rdi, [rbp-544]
  mov r11, [rdi]
  call r11
  jmp .L465
  .L464:
  mov rax, [rbp-560]
  push rax
  mov rax, [rbp-552]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-544]
  call rt_apply
  add rsp, 16
  .L465:
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-600], rax
  sub rsp, 8
  mov rax, [rbp-600]
  push rax
  mov rax, [rbp-592]
  push rax
  mov rax, [rbp-584]
  push rax
  mov rax, [rbp-576]
  push rax
  mov rax, [rbp-568]
  push rax
  mov rax, [rbp-536]
  push rax
  mov rax, [rbp-528]
  push rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov rdx, [rbp-496]
  mov rcx, [rbp-504]
  mov r8, [rbp-512]
  mov r9, [rbp-520]
  call vuna_Vuna_x46_Compiler_x46_Driver_x46_SplitGen_x46_splitProgramFiles
  add rsp, 64
  jmp .L457
  .L456:
  call rt_trap_impossible
  .L457:
  .L454:
  jmp .L452
  .L451:
  call rt_trap_impossible
  .L452:
  .L449:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
