.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 4
  .ascii "Type"
.Llit_1:
  .quad 3
  .ascii "Nil"
.Llit_2:
  .quad 4
  .ascii "Cons"
.Llit_3:
  .quad 2
  .ascii "::"
.Llit_4:
  .quad 4
  .ascii "Show"
.Llit_5:
  .quad 59
  .ascii " (class Show is not in scope; add `import Base.Class.Show`)"
.Llit_6:
  .quad 2
  .ascii "Eq"
.Llit_7:
  .quad 55
  .ascii " (class Eq is not in scope; add `import Base.Class.Eq`)"
.Llit_8:
  .quad 3
  .ascii "Ord"
.Llit_9:
  .quad 57
  .ascii " (class Ord is not in scope; add `import Base.Class.Ord`)"
.Llit_10:
  .quad 4
  .ascii "show"
.Llit_11:
  .quad 50
  .ascii " (class method show; add `import Base.Class.Show`)"
.Llit_12:
  .quad 2
  .ascii "eq"
.Llit_13:
  .quad 46
  .ascii " (class method eq; add `import Base.Class.Eq`)"
.Llit_14:
  .quad 3
  .ascii "neq"
.Llit_15:
  .quad 47
  .ascii " (class method neq; add `import Base.Class.Eq`)"
.Llit_16:
  .quad 2
  .ascii "lt"
.Llit_17:
  .quad 47
  .ascii " (class method lt; add `import Base.Class.Ord`)"
.Llit_18:
  .quad 2
  .ascii "le"
.Llit_19:
  .quad 47
  .ascii " (class method le; add `import Base.Class.Ord`)"
.Llit_20:
  .quad 2
  .ascii "gt"
.Llit_21:
  .quad 47
  .ascii " (class method gt; add `import Base.Class.Ord`)"
.Llit_22:
  .quad 2
  .ascii "ge"
.Llit_23:
  .quad 47
  .ascii " (class method ge; add `import Base.Class.Ord`)"
.Llit_24:
  .quad 0
  .ascii ""
.Llit_25:
  .quad 1
  .ascii "."
.Llit_26:
  .quad 1
  .ascii "|"
.Llit_27:
  .quad 2
  .ascii ", "
.Llit_28:
  .quad 4
  .ascii "ctor"
.Llit_29:
  .quad 14
  .ascii "namespace path"
.Llit_30:
  .quad 5
  .ascii "value"
.Llit_31:
  .quad 4
  .ascii "type"
.Llit_32:
  .quad 11
  .ascii "constructor"
.Llit_33:
  .quad 1
  .ascii "_"
.Llit_34:
  .quad 4
  .ascii "main"
.Llit_35:
  .quad 2
  .ascii "++"
.Llit_36:
  .quad 6
  .ascii "MkUnit"
.Llit_37:
  .quad 8
  .ascii "resolver"
.Llit_38:
  .quad 38
  .ascii "hidden reference to unknown intrinsic "
.Llit_39:
  .quad 3
  .ascii ">>="
.Llit_40:
  .quad 4
  .ascii "bind"
.Llit_41:
  .quad 5
  .ascii "Data."
.Llit_42:
  .quad 4
  .ascii "name"
.Llit_43:
  .quad 4
  .ascii "Unit"
.Llit_44:
  .quad 2
  .ascii "do"
.Llit_45:
  .quad 2
  .ascii "if"
.Llit_46:
  .quad 4
  .ascii "case"
.Llit_47:
  .quad 3
  .ascii "let"
.Llit_48:
  .quad 3
  .ascii "lam"
.Llit_49:
  .quad 5
  .ascii "float"
.Llit_50:
  .quad 3
  .ascii "str"
.Llit_51:
  .quad 3
  .ascii "int"
.Llit_52:
  .quad 3
  .ascii "app"
.Llit_53:
  .quad 4
  .ascii "var "
.Llit_54:
  .quad 5
  .ascii "other"
.Llit_55:
  .quad 17
  .ascii "empty dotted name"
.Llit_56:
  .quad 1
  .ascii "!"
.Llit_57:
  .quad 28
  .ascii "unexpanded macro invocation "
.Llit_58:
  .quad 36
  .ascii "unexpected instance body declaration"
.Llit_59:
  .quad 23
  .ascii "Base.Data.String.String"
.Llit_60:
  .quad 3
  .ascii "Row"
.Llit_61:
  .quad 7
  .ascii "<entry>"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound:
  mov rax, 1073741824
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_builtinArity
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_builtinArity:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_findIntrinsic
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intrinsicVisible
  test rax, rax
  je .L3
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intrinsicArity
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
  jmp .L4
  .L3:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 0
  jne .L5
  .L1x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isTypeFormName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isTypeFormName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_typeFormNameTypes]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isUniverseName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isUniverseName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_listCtorShortNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_listCtorShortNames:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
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
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isListCtorShortName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isListCtorShortName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L9:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_listCtorShortNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isBuiltinName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isBuiltinName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L10:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_builtinArity
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L11
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L12
  .L11:
  cmp qword ptr [rbp-32], 0
  jne .L13
  .L11x:
  mov rax, 0
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isDtPreludeName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isDtPreludeName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L15:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_dtPreludeNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_classImportHint
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_classImportHint:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L16:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L17
  lea rax, [rip + .Llit_5]
  jmp .L18
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L19
  lea rax, [rip + .Llit_7]
  jmp .L20
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L21
  lea rax, [rip + .Llit_9]
  jmp .L22
  .L21:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L23
  lea rax, [rip + .Llit_11]
  jmp .L24
  .L23:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L25
  lea rax, [rip + .Llit_13]
  jmp .L26
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L27
  lea rax, [rip + .Llit_15]
  jmp .L28
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L29
  lea rax, [rip + .Llit_17]
  jmp .L30
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L31
  lea rax, [rip + .Llit_19]
  jmp .L32
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L33
  lea rax, [rip + .Llit_21]
  jmp .L34
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L35
  lea rax, [rip + .Llit_23]
  jmp .L36
  .L35:
  lea rax, [rip + .Llit_24]
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_declValueNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_declValueNames:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L38
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 3
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 1
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 2
  jne .L44
  .L42x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-272], rdx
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
  jmp .L45
  .L44:
  cmp rbx, 7
  jne .L46
  .L44x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L47
  .L46:
  test rbx, rbx
  jne .L48
  .L46x:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L49
  .L48:
  cmp rbx, 5
  jne .L50
  .L48x:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L51
  .L50:
  cmp rbx, 6
  jne .L52
  .L50x:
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
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L53
  .L52:
  call rt_trap_impossible
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_declValueNames
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_declValueNames:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_declValueNames
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valueNamesOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valueNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L54:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_declValueNames_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf_lam60
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf_lam60:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorName
  mov rsi, rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf:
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
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L56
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
  cmp qword ptr [rbp-64], 0
  jne .L58
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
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
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf_lam60]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L58:
  cmp qword ptr [rbp-64], 5
  jne .L61
  .L58x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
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
  mov rax, [rbp-192]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L62
  .L61:
  cmp qword ptr [rbp-64], 1
  jne .L63
  .L61x:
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
  jmp .L55
  .L63:
  cmp qword ptr [rbp-64], 2
  jne .L65
  .L63x:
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
  jmp .L55
  .L65:
  cmp qword ptr [rbp-64], 3
  jne .L67
  .L65x:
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
  jmp .L55
  .L67:
  cmp qword ptr [rbp-64], 4
  jne .L69
  .L67x:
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
  jmp .L55
  .L69:
  cmp qword ptr [rbp-64], 6
  jne .L71
  .L69x:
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
  jmp .L55
  .L71:
  cmp qword ptr [rbp-64], 7
  jne .L73
  .L71x:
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
  jmp .L55
  .L73:
  call rt_trap_impossible
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L59:
  jmp .L57
  .L56:
  cmp qword ptr [rbp-32], 0
  jne .L75
  .L56x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  jmp .L76
  .L75:
  call rt_trap_impossible
  .L76:
  .L57:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_namespacesOfWithTbl
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_namespacesOfWithTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L77:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valueNamesOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorsOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_typeNamesOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandsOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_openModuleNames
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_openIndicesOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-176], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_namespacesOfWith
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_namespacesOfWith:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleTblOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_namespacesOfWithTbl
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets_lam80
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets_lam80:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets_lam81
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets_lam81:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L79:
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets_lam80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets_lam81]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L82:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairIsDataCtor
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairIsDataCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L83:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_isDataOrRecordCtorTarget
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairIsDataCtor
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairIsDataCtor:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairIsDataCtor
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_importedCtorTargets_lam85
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_importedCtorTargets_lam85:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget_1]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairIsDataCtor_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L86
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L87
  .L86:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L87:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_importedCtorTargets
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_importedCtorTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L84:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingCtorFromIdx
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_importedCtorTargets_lam85]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_notEmptyList
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_notEmptyList:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L89
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L90
  .L89:
  cmp qword ptr [rbp-32], 0
  jne .L91
  .L89x:
  mov rax, 0
  jmp .L92
  .L91:
  call rt_trap_impossible
  .L92:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates_lam94
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates_lam94:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_notEmptyList
  test rax, rax
  je .L95
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isListCtorShortName
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L96
  .L95:
  mov rax, 0
  .L96:
  test rax, rax
  je .L97
  mov rax, [rbp-48]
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
  jmp .L98
  .L97:
  mov rdi, [rbp-48]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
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
  .L98:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rcx
  mov qword ptr [rbp-48], r8
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_importedCtorTargets
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates_lam94]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_realModuleName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_realModuleName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L99:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_resolveModuleNameIn
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L100
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L101
  .L100:
  cmp qword ptr [rbp-40], 0
  jne .L102
  .L100x:
  mov rax, [rbp-24]
  jmp .L103
  .L102:
  call rt_trap_impossible
  .L103:
  .L101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathKey
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathKey:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_26]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memPathKey
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memPathKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L105:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L106
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathKey
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L108
  mov rax, 1
  jmp .L109
  .L108:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L105
  .L109:
  jmp .L107
  .L106:
  cmp qword ptr [rbp-40], 0
  jne .L110
  .L106x:
  mov rax, 0
  jmp .L111
  .L110:
  call rt_trap_impossible
  .L111:
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathResults
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathResults:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L113
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathKey
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memPathKey
  test rax, rax
  je .L115
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L112
  .L115:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathResults
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L116:
  jmp .L114
  .L113:
  cmp qword ptr [rbp-32], 0
  jne .L117
  .L113x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L118
  .L117:
  call rt_trap_impossible
  .L118:
  .L114:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L119:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L120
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
  jne .L122
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L123
  .L122:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L123:
  jmp .L121
  .L120:
  cmp qword ptr [rbp-32], 0
  jne .L124
  .L120x:
  lea rax, [rip + .Llit_24]
  jmp .L125
  .L124:
  call rt_trap_impossible
  .L125:
  .L121:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lastSegmentOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lastSegmentOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L126:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_lastSeg
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L127:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L128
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
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L130
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L131
  .L130:
  cmp qword ptr [rbp-96], 0
  jne .L132
  .L130x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L127
  .L132:
  call rt_trap_impossible
  .L133:
  .L131:
  jmp .L129
  .L128:
  cmp qword ptr [rbp-40], 0
  jne .L134
  .L128x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L135
  .L134:
  call rt_trap_impossible
  .L135:
  .L129:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L136:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L137
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  jmp .L138
  .L137:
  cmp qword ptr [rbp-40], 0
  jne .L139
  .L137x:
  mov rax, [rbp-16]
  jmp .L140
  .L139:
  call rt_trap_impossible
  .L140:
  .L138:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam156
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam156:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam155
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam155:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam156]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam150
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam150:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L151
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L152
  .L151:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L152:
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L153
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits
  .L153:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam155]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L154:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L141:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L142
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
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L144
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L146
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L148
  mov rdi, [rbp-24]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_exportsOfIn
  mov qword ptr [rbp-152], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits_lam150]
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L141
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L141
  .L147:
  jmp .L145
  .L144:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L141
  .L145:
  jmp .L143
  .L142:
  cmp qword ptr [rbp-56], 0
  jne .L157
  .L142x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  jmp .L158
  .L157:
  call rt_trap_impossible
  .L158:
  .L143:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L159:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportValues
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L160
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportTypes
  .L160:
  mov rax, [rbp-32]
  .L161:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L162:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportTypes
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L163
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportValues
  .L163:
  mov rax, [rbp-32]
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_anyCtorNamed
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_anyCtorNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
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
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L168
  mov rax, 1
  jmp .L169
  .L168:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L165
  .L169:
  jmp .L167
  .L166:
  cmp qword ptr [rbp-40], 0
  jne .L170
  .L166x:
  mov rax, 0
  jmp .L171
  .L170:
  call rt_trap_impossible
  .L171:
  .L167:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInDecls
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L172:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L173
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
  cmp qword ptr [rbp-88], 0
  jne .L175
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+40]
  mov rdx, [rbp-80]
  mov rax, [rdx+48]
  mov rdx, [rbp-80]
  mov rax, [rdx+56]
  mov rdx, [rbp-80]
  mov rax, [rdx+64]
  mov rdx, [rbp-80]
  mov rax, [rdx+72]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+80]
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L177
  mov rdi, [rbp-32]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_anyCtorNamed
  test rax, rax
  je .L179
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_ctorCanonical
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
  jmp .L180
  .L179:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L180:
  jmp .L178
  .L177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L178:
  jmp .L176
  .L175:
  cmp qword ptr [rbp-88], 5
  jne .L181
  .L175x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov rax, [rdx+40]
  mov rdx, [rbp-80]
  mov rax, [rdx+48]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+56]
  mov rdi, [rbp-16]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L183
  mov rdi, [rbp-216]
  mov rsi, [rbp-32]
  call rt_str_eq
  jmp .L184
  .L183:
  mov rax, 0
  .L184:
  test rax, rax
  je .L185
  .L184x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L186
  .L185:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L186:
  jmp .L182
  .L181:
  cmp qword ptr [rbp-88], 1
  jne .L187
  .L181x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L187:
  cmp qword ptr [rbp-88], 2
  jne .L189
  .L187x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L189:
  cmp qword ptr [rbp-88], 3
  jne .L191
  .L189x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L191:
  cmp qword ptr [rbp-88], 4
  jne .L193
  .L191x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L193:
  cmp qword ptr [rbp-88], 6
  jne .L195
  .L193x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L195:
  cmp qword ptr [rbp-88], 7
  jne .L197
  .L195x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L172
  .L197:
  call rt_trap_impossible
  .L198:
  .L196:
  .L194:
  .L192:
  .L190:
  .L188:
  .L182:
  .L176:
  jmp .L174
  .L173:
  cmp qword ptr [rbp-56], 0
  jne .L199
  .L173x:
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L174:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_findFamilyCtorInModules
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_findFamilyCtorInModules:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L201:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L202
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleNameOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleDeclsOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInDecls
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L204
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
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
  jmp .L205
  .L204:
  cmp qword ptr [rbp-112], 0
  jne .L206
  .L204x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L201
  .L206:
  call rt_trap_impossible
  .L207:
  .L205:
  jmp .L203
  .L202:
  cmp qword ptr [rbp-48], 0
  jne .L208
  .L202x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorRelFamily
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorRelFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_prefixOfName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInFamily_lam212
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInFamily_lam212:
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
  mov qword ptr [rbp-40], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L213
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorRelFamily
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L213:
  mov rax, 0
  .L214:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInFamily
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L211:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInFamily_lam212]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L215
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L217
  mov rdi, [rbp-24]
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L218
  .L217:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_findFamilyCtorInModules
  .L218:
  jmp .L216
  .L215:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_findFamilyCtorInModules
  .L216:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L219:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_allEq
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_allEq:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L220:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L221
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
  je .L223
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L220
  .L223:
  mov rax, 0
  .L224:
  jmp .L222
  .L221:
  cmp qword ptr [rbp-40], 0
  jne .L225
  .L221x:
  mov rax, 1
  jmp .L226
  .L225:
  call rt_trap_impossible
  .L226:
  .L222:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_allSameTarget
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_allSameTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L227:
  mov rax, [rbp-16]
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_allEq
  .L228:
  cmp qword ptr [rbp-32], 0
  jne .L230
  .L228x:
  mov rax, 1
  jmp .L231
  .L230:
  call rt_trap_impossible
  .L231:
  .L229:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqueCtorTarget
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqueCtorTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L232:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L233
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_allSameTarget
  test rax, rax
  je .L235
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget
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
  jmp .L236
  .L235:
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-136]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L236:
  jmp .L234
  .L233:
  cmp qword ptr [rbp-48], 0
  jne .L237
  .L233x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L237:
  call rt_trap_impossible
  .L238:
  .L234:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam252
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam252:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam251
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam251:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam252]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam248
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam248:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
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
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportCtors
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L249
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits
  .L249:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam251]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  .L250:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L239:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L240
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
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L242
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L244
  mov rdi, [rbp-112]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L246
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_exportsOfIn
  mov qword ptr [rbp-144], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits_lam248]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L246:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L239
  .L244:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L239
  .L245:
  jmp .L243
  .L242:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L239
  .L243:
  jmp .L241
  .L240:
  cmp qword ptr [rbp-48], 0
  jne .L253
  .L240x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L254
  .L253:
  call rt_trap_impossible
  .L254:
  .L241:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L255:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L256
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  jmp .L257
  .L256:
  mov rax, 0
  .L257:
  test rax, rax
  je .L258
  .L257x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L258:
  mov rax, 0
  .L259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam280
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam280:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam286
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam286:
  push rbp
  mov rbp, rsp
  sub rsp, 160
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam283
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam283:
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
  mov qword ptr [rbp-64], rsi
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, rsi
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInDecls
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L284
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits
  mov qword ptr [rbp-136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam286]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L284:
  cmp qword ptr [rbp-120], 0
  jne .L287
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits
  .L287:
  call rt_trap_impossible
  .L288:
  .L285:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam273
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam273:
  push rbp
  mov rbp, rsp
  sub rsp, 208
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
  mov qword ptr [rbp-56], rsi
  mov rdi, rsi
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportType
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L274
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyEntryOf_3]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L276
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L277
  .L276:
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L277:
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L278
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits
  mov qword ptr [rbp-168], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam280]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L278:
  cmp qword ptr [rbp-144], 0
  jne .L281
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_moduleDeclsIn
  mov qword ptr [rbp-192], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam283]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L281:
  call rt_trap_impossible
  .L282:
  .L279:
  jmp .L275
  .L274:
  cmp qword ptr [rbp-72], 0
  jne .L289
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits
  .L289:
  call rt_trap_impossible
  .L290:
  .L275:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L260:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L261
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
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L263
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L265
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L267
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L269
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-40]
  call rt_str_eq
  jmp .L270
  .L269:
  mov rax, 0
  .L270:
  test rax, rax
  je .L271
  .L270x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_exportsOfIn
  mov qword ptr [rbp-184], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits_lam273]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L271:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L260
  .L267:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L260
  .L268:
  jmp .L266
  .L265:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L260
  .L266:
  jmp .L264
  .L263:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L260
  .L264:
  jmp .L262
  .L261:
  cmp qword ptr [rbp-56], 0
  jne .L291
  .L261x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L292
  .L291:
  call rt_trap_impossible
  .L292:
  .L262:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_selectorRecordTarget
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_selectorRecordTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L293:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L294
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L295
  .L294:
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingTypeFromIdx
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L296
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L298
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-176]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L300
  mov rax, [rbp-192]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L301
  .L300:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L301:
  jmp .L299
  .L298:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L299:
  jmp .L297
  .L296:
  cmp qword ptr [rbp-128], 1
  jne .L302
  .L296x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L297:
  .L295:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L304:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L305
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L304
  .L305:
  cmp qword ptr [rbp-48], 0
  jne .L307
  .L305x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L308
  .L307:
  call rt_trap_impossible
  .L308:
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dottedFieldSelector
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dottedFieldSelector:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L309:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L310
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_selectorRecordTarget
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L312
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L313
  .L312:
  cmp qword ptr [rbp-96], 0
  jne .L314
  .L312x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L315
  .L314:
  call rt_trap_impossible
  .L315:
  .L313:
  jmp .L311
  .L310:
  cmp qword ptr [rbp-64], 0
  jne .L316
  .L310x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L317
  .L316:
  call rt_trap_impossible
  .L317:
  .L311:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_takeSegs
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_takeSegs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L318:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L319
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L321
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L322
  .L321:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_takeSegs
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L322:
  jmp .L320
  .L319:
  cmp qword ptr [rbp-40], 0
  jne .L323
  .L319x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L324
  .L323:
  call rt_trap_impossible
  .L324:
  .L320:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_longestNamespaceEntryGo
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_longestNamespaceEntryGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L325:
  test rbx, rbx
  jg .L326
  .L325x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L327
  .L326:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_takeSegs
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportModule
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L328
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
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
  jmp .L329
  .L328:
  cmp qword ptr [rbp-80], 0
  jne .L330
  .L328x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  jmp .L325
  .L330:
  call rt_trap_impossible
  .L331:
  .L329:
  .L327:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_longestNamespaceEntry
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_longestNamespaceEntry:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_longestNamespaceEntryGo
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dropSegs
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dropSegs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L333:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L334
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L336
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
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L337
  .L336:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L333
  .L337:
  jmp .L335
  .L334:
  cmp qword ptr [rbp-40], 0
  jne .L338
  .L334x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L339
  .L338:
  call rt_trap_impossible
  .L339:
  .L335:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel_lam345
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel_lam345:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-48], rsi
  mov rdi, rsi
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_longestNamespaceEntry
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L346
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dropSegs
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel
  .L346:
  cmp qword ptr [rbp-72], 0
  jne .L348
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  jmp .L349
  .L348:
  call rt_trap_impossible
  .L349:
  .L347:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L340:
  mov rax, [rbp-16]
  test rax, rax
  jg .L341
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L341:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_notEmptyList
  test rax, rax
  je .L343
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_exportsOfIn
  mov qword ptr [rbp-56], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel_lam345]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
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
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L343:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  .L344:
  .L342:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePaths
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePaths:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L350:
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePathsFuel
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates_lam354
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates_lam354:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L351:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L352
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespacePaths
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates_lam354]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L352:
  cmp qword ptr [rbp-56], 0
  jne .L355
  .L352x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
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
  jmp .L356
  .L355:
  call rt_trap_impossible
  .L356:
  .L353:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_realModuleName
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_realModuleName:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_realModuleName
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry_lam364
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry_lam364:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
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
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathResults
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L365
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry
  .L365:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L366:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L357:
  cmp rbx, 1
  jge .L358
  .L357x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L359
  .L358:
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_takeSegs
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_qualifierCandidates
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L360
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  jmp .L357
  .L360:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_realModuleName_2]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L362
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r11, [rdi]
  call r11
  jmp .L363
  .L362:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L363:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dropSegs
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_walkNamespaceCandidates
  mov qword ptr [rbp-192], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry_lam364]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L359:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L367:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixesTry
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam375
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam375:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam372
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam372:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L373
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L373:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam375_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L374:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam369
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam369:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L370
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L370:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam372]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L371:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L368:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified_lam369]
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam391
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam391:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam390
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam390:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam391_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_map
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam387
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam387:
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
  mov qword ptr [rbp-40], rsi
  mov rdi, rsi
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueEntries
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L388
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits
  .L388:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam390]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L389:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam398
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam398:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exportTarget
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam397
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam397:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam398]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam394
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam394:
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_findExportValues
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L395
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits
  .L395:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam397]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  .L396:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L376:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L377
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
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L379
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L379:
  cmp qword ptr [rbp-104], 1
  jne .L381
  .L379x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L383
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L385
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_exportsOfIn
  mov qword ptr [rbp-144], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam387]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L385:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L383:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L392
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_exportsOfIn
  mov qword ptr [rbp-168], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits_lam394]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L392:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L376
  .L384:
  jmp .L382
  .L381:
  call rt_trap_impossible
  .L382:
  .L380:
  jmp .L378
  .L377:
  cmp qword ptr [rbp-48], 0
  jne .L399
  .L377x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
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
  jmp .L400
  .L399:
  call rt_trap_impossible
  .L400:
  .L378:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathTargets
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L401:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L402
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathKey
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memPathKey
  test rax, rax
  je .L404
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L401
  .L404:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathTargets
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L405:
  jmp .L403
  .L402:
  cmp qword ptr [rbp-32], 0
  jne .L406
  .L402x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L407
  .L406:
  call rt_trap_impossible
  .L407:
  .L403:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isEmptyPaths
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isEmptyPaths:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L408:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L409
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L410
  .L409:
  cmp qword ptr [rbp-32], 0
  jne .L411
  .L409x:
  mov rax, 1
  jmp .L412
  .L411:
  call rt_trap_impossible
  .L412:
  .L410:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam420
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam420:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam417
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam417:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L418
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L418:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam420_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L419:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam414
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam414:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isEmptyPaths
  test rax, rax
  je .L415
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L415:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam417]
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
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L416:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L413:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly_lam414]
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam433
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam433:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam430
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam430:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L431
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L431:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam433_1]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L432:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L421:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L422
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L423
  .L422:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isIntrinsicTypeName
  test rax, rax
  je .L424
  mov rax, [rbp-48]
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
  jmp .L425
  .L424:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isTypeFormName
  test rax, rax
  je .L426
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L427
  .L426:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L428
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeTargetOnly
  .L428:
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingTypeFromIdx
  mov qword ptr [rbp-208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget_lam430]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L427:
  .L425:
  .L423:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor_lam435
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor_lam435:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-56]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorTargetInFamily
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L436
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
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
  jmp .L437
  .L436:
  cmp qword ptr [rbp-72], 0
  jne .L438
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  jmp .L439
  .L438:
  call rt_trap_impossible
  .L439:
  .L437:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L434:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_prefixOfName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_lastSeg
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTarget
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor_lam435]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam450
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam450:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam447
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam447:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L448
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L448:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lastSegmentOf
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam450_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L449:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam444
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam444:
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
  mov qword ptr [rbp-48], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_notEmptyList
  test rax, rax
  je .L445
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqueCtorTarget
  .L445:
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lastSegmentOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorFamilyHits
  mov qword ptr [rbp-136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam447]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L446:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam441
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam441:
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
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isEmptyPaths
  test rax, rax
  je .L442
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor
  .L442:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorEntryHits
  mov qword ptr [rbp-104], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam444]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L443:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L440:
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes
  mov qword ptr [rbp-96], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted_lam441]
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
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath_lam455
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath_lam455:
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_uniqPathTargets
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L456
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L458
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L460
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  jmp .L461
  .L460:
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-280]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L461:
  jmp .L459
  .L458:
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 0
  jne .L462
  mov rax, [rbp-88]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L463
  .L462:
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-432]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-504], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-528], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_commaJoin
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-504]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L463:
  .L459:
  jmp .L457
  .L456:
  cmp qword ptr [rbp-56], 0
  jne .L464
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-560]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-624], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-624]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L464:
  call rt_trap_impossible
  .L465:
  .L457:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath_lam452
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath_lam452:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isEmptyPaths
  test rax, rax
  je .L453
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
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
  jmp .L454
  .L453:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pathEntryHits
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath_lam455]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L454:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L451:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_takeSegs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath_lam452]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valuePairTargets
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valuePairTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L466:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L467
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
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L469
  mov rax, 1
  jmp .L470x
  .L469:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_isDataOrRecordCtorTarget
  .L470:
  test rax, rax
  je .L471
  .L470x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L466
  .L471:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valuePairTargets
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
  .L472:
  jmp .L468
  .L467:
  cmp qword ptr [rbp-40], 0
  jne .L473
  .L467x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L474
  .L473:
  call rt_trap_impossible
  .L474:
  .L468:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueOrOver
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueOrOver:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L475:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L476
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L478
  mov rax, [rbp-80]
  jmp .L479
  .L478:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  .L479:
  jmp .L477
  .L476:
  cmp qword ptr [rbp-72], 0
  jne .L480
  .L476x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  .L480:
  call rt_trap_impossible
  .L481:
  .L477:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickCtorOrOver
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickCtorOrOver:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L482:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L483
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L485
  mov rax, [rbp-48]
  jmp .L486
  .L485:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  .L486:
  jmp .L484
  .L483:
  cmp qword ptr [rbp-40], 0
  jne .L487
  .L483x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  .L487:
  call rt_trap_impossible
  .L488:
  .L484:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor_lam501
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor_lam501:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L502
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_suggest
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L504
  mov rsi, [rbp-88]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L505
  .L504:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L505:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L502:
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickCtorOrOver
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L503:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor_lam494
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor_lam494:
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
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L495
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L497
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L498
  .L497:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isIntrinsicName
  test rax, rax
  je .L499
  mov rax, [rbp-32]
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
  jmp .L500
  .L499:
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingCtorFromIdx
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor_lam501]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L500:
  .L498:
  jmp .L496
  .L495:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickCtorOrOver
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L496:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L489:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
  test rax, rax
  je .L490
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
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
  jmp .L491
  .L490:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L492
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted
  .L492:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor_lam494]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L491:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  .L506:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L507
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L507:
  mov rax, [rbp-24]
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
  .L508:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  .L509:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L510
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L510:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L512
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L512:
  mov rax, [rbp-24]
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
  .L513:
  .L511:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopName_lam515
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopName_lam515:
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L514:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopName_lam515]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_mangleEntryValue
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_mangleEntryValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L516:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_entryModuleName]
  call rt_str_eq
  test rax, rax
  je .L517
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  jmp .L518
  .L517:
  mov rax, 0
  .L518:
  test rax, rax
  je .L519
  .L518x:
  mov rax, [rbp-24]
  jmp .L520
  .L519:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  .L520:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName_lam522
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName_lam522:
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_mangleEntryValue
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L521:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName_lam522]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_templateChunks
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_templateChunks:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L523:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L524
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
  cmp qword ptr [rbp-72], 1
  jne .L526
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_interpMethodName]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_exprRef
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_exprRef
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_templateChunks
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
  jmp .L527
  .L526:
  cmp qword ptr [rbp-72], 0
  jne .L528
  .L526x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L530
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L523
  .L530:
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_templateChunks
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
  .L531:
  jmp .L529
  .L528:
  call rt_trap_impossible
  .L529:
  .L527:
  jmp .L525
  .L524:
  cmp qword ptr [rbp-40], 0
  jne .L532
  .L524x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L533
  .L532:
  call rt_trap_impossible
  .L533:
  .L525:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_concatLeft
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_concatLeft:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L534:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L535
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L534
  .L535:
  cmp qword ptr [rbp-48], 0
  jne .L537
  .L535x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L538
  .L537:
  call rt_trap_impossible
  .L538:
  .L536:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lowerTemplate
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lowerTemplate:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L539:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_templateChunks
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L540
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L541
  .L540:
  cmp qword ptr [rbp-40], 1
  jne .L542
  .L540x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_concatLeft
  .L542:
  call rt_trap_impossible
  .L543:
  .L541:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkDebugConstruct
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkDebugConstruct:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L544:
  mov rax, [rbp-16]
  test rax, rax
  je .L545
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isDebugOnlyName
  test rax, rax
  je .L547
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L549
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L550
  .L549:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 80
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-120]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L550:
  jmp .L548
  .L547:
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L548:
  jmp .L546
  .L545:
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L546:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_modulePackageIn
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_modulePackageIn:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L551:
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
  jne .L552
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulePackageOf
  .L552:
  cmp qword ptr [rbp-80], 0
  jne .L554
  .L552x:
  lea rax, [rip + .Llit_24]
  jmp .L555
  .L554:
  call rt_trap_impossible
  .L555:
  .L553:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_unitPackage
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_unitPackage:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L556:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_modulePackageIn
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L557
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+88]
  jmp .L558
  .L557:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_modulePackageIn
  .L558:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isParserSyntaxName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isParserSyntaxName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L559:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L560
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isParserSurface
  .L560:
  cmp qword ptr [rbp-32], 0
  jne .L562
  .L560x:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpBinderName]
  call rt_str_eq
  test rax, rax
  je .L564
  mov rax, 1
  jmp .L565
  .L564:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_handleOpIndexBinderName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L565:
  jmp .L563
  .L562:
  call rt_trap_impossible
  .L563:
  .L561:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isAllowedInternalName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isAllowedInternalName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L566:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_unitPackage
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_allowsInternalNames
  test rax, rax
  je .L567
  mov rax, 1
  jmp .L568
  .L567:
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isParserSyntaxName
  .L568:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam573
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam573:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam570
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam570:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-40], rax
  mov rdi, rdx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L571
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L572
  .L571:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L572:
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam573]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam574
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam574:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam575
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam575:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam576
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam576:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam577
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam577:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov qword ptr [rbp-32], rcx
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, rcx
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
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
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam585
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam585:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam590
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam590:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam601
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam601:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam612
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam612:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam578
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam578:
  push rbp
  mov rbp, rsp
  sub rsp, 992
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rbp-64], rdx
  mov qword ptr [rbp-72], rcx
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L579
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 3
  jne .L581
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L583
  mov rsi, [rbp-136]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L584
  .L583:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L584:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, [rbp-184]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam585]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L581:
  cmp qword ptr [rbp-120], 2
  jne .L586
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L588
  mov rsi, [rbp-248]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L589
  .L588:
  sub rsp, 8
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L589:
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_TupleArity_x46_tupleCtorName
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, [rbp-288]
  mov r8, [rbp-296]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam590]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L586:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
  test rax, rax
  je .L591
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-376], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-344]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L592
  .L591:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
  test rax, rax
  je .L593
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isAllowedInternalName
  test rax, rax
  je .L595
  mov rax, [rbp-56]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-448]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-496], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L596
  .L595:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L597
  mov rsi, [rbp-560]
  mov rdi, [rbp-552]
  mov r11, [rdi]
  call r11
  jmp .L598
  .L597:
  sub rsp, 8
  mov rax, [rbp-560]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-552]
  call rt_apply
  add rsp, 16
  .L598:
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L596:
  jmp .L594
  .L593:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L599
  mov rsi, [rbp-624]
  mov rdi, [rbp-616]
  mov r11, [rdi]
  call r11
  jmp .L600
  .L599:
  sub rsp, 8
  mov rax, [rbp-624]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-616]
  call rt_apply
  add rsp, 16
  .L600:
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-648], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-656], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam601]
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L594:
  .L592:
  .L587:
  .L582:
  jmp .L580
  .L579:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
  test rax, rax
  je .L602
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-704], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-672]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-720], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-752]
  mov qword ptr [rdx], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L603
  .L602:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
  test rax, rax
  je .L604
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isAllowedInternalName
  test rax, rax
  je .L606
  mov rax, [rbp-56]
  mov qword ptr [rbp-776], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-808], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-776]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-824], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-856]
  mov qword ptr [rdx], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L607
  .L606:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-880]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L608
  mov rsi, [rbp-888]
  mov rdi, [rbp-880]
  mov r11, [rdi]
  call r11
  jmp .L609
  .L608:
  sub rsp, 8
  mov rax, [rbp-888]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-880]
  call rt_apply
  add rsp, 16
  .L609:
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-920]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L607:
  jmp .L605
  .L604:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L610
  mov rsi, [rbp-952]
  mov rdi, [rbp-944]
  mov r11, [rdi]
  call r11
  jmp .L611
  .L610:
  sub rsp, 8
  mov rax, [rbp-952]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-944]
  call rt_apply
  add rsp, 16
  .L611:
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-960]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-976], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam612]
  mov rdx, [rbp-984]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-984]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L605:
  .L603:
  .L580:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam618
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam618:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam613
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam613:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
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
  mov qword ptr [rbp-64], rdx
  mov qword ptr [rbp-72], rcx
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
  test rax, rax
  je .L614
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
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
  jmp .L615
  .L614:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L616
  mov rsi, [rbp-192]
  mov rdi, [rbp-184]
  mov r11, [rdi]
  call r11
  jmp .L617
  .L616:
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-184]
  call rt_apply
  add rsp, 16
  .L617:
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam618]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L615:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L569:
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam570]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam574_1]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam575_2]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam576_2]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam577_3]
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam578]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 3
  mov rax, [rbp-24]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-120], rdx
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg_lam613]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 3
  mov rax, [rbp-24]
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
  mov qword ptr [rbp-136], rdx
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L619:
  mov rax, [rbp-16]
  test rax, rax
  jg .L620
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L620:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePatAlg
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldPatAlg
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats_lam628
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats_lam628:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats_lam627
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats_lam627:
  push rbp
  mov rbp, rsp
  sub rsp, 176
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
  mov qword ptr [rbp-80], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  sub rsp, 8
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats
  add rsp, 16
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats_lam628]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L622:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L623
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L625
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L625:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-160], rax
  sub rsp, 8
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats_lam627]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L623:
  cmp qword ptr [rbp-80], 0
  jne .L629
  .L623x:
  test rbx, rbx
  jg .L631
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L631:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L632:
  jmp .L630
  .L629:
  call rt_trap_impossible
  .L630:
  .L624:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds_lam637
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds_lam637:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds_lam636
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds_lam636:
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
  mov qword ptr [rbp-80], rsi
  mov rdx, rsi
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
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r9, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds_lam637]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L633:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L634
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  sub rsp, 8
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
  add rsp, 16
  mov qword ptr [rbp-160], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds_lam636]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L634:
  cmp qword ptr [rbp-72], 0
  jne .L638
  .L634x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L639
  .L638:
  call rt_trap_impossible
  .L639:
  .L635:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_hiddenRef
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_hiddenRef:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L640:
  mov rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_String_x46_substring
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_findIntrinsic
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L641
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L642
  .L641:
  cmp qword ptr [rbp-80], 0
  jne .L643
  .L641x:
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L643:
  call rt_trap_impossible
  .L644:
  .L642:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_normalizeSyntaxNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_normalizeSyntaxNames:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L645:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L646
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L648
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L650
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 2
  jne .L652
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_TupleArity_x46_tupleCtorName
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L653
  .L652:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L653:
  jmp .L651
  .L650:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L651:
  jmp .L649
  .L648:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L649:
  jmp .L647
  .L646:
  cmp qword ptr [rbp-32], 0
  jne .L654
  .L646x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L656
  mov rdx, [rbp-272]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 3
  jne .L658
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L659
  .L658:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L659:
  jmp .L657
  .L656:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L657:
  jmp .L655
  .L654:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L655:
  .L647:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_doBindNameCandidates
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_doBindNameCandidates:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDecl_lam661
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDecl_lam661:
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
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_ctorCanonical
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDecl
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L660:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
  mov qword ptr [rbp-48], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDecl_lam661]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerTypeName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L662:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L663
  mov rax, 0
  jmp .L664
  .L663:
  cmp qword ptr [rbp-32], 1
  jne .L665
  .L663x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isLowerChar
  .L665:
  call rt_trap_impossible
  .L666:
  .L664:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_startsUpperName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_startsUpperName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L667:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L668
  mov rax, 0
  jmp .L669
  .L668:
  cmp qword ptr [rbp-32], 1
  jne .L670
  .L668x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  cmp rax, 65
  jl .L672
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 90
  setle al
  jmp .L673
  .L672:
  mov rax, 0
  .L673:
  jmp .L671
  .L670:
  call rt_trap_impossible
  .L671:
  .L669:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorResult
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorResult:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L674:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L675
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L676
  .L675:
  cmp qword ptr [rbp-64], 1
  jne .L677
  .L675x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L679
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L680
  .L679:
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, [rbp-160]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L680:
  jmp .L678
  .L677:
  call rt_trap_impossible
  .L678:
  .L676:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam698
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam698:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam695
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam695:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L696
  mov rax, [rbp-24]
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
  jmp .L697
  .L696:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam698_1]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L697:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam699
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam699:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam692
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam692:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L693
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingTypeFromIdx
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam695]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L693:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam699_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L694:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam700
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam700:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam689
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam689:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L690
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingCtorFromIdx
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam692]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L690:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam700_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L691:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam684
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam684:
  push rbp
  mov rbp, rsp
  sub rsp, 128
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
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L685
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  jmp .L686
  .L685:
  cmp qword ptr [rbp-56], 0
  jne .L687
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingValueFromIdx
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam689]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L687:
  call rt_trap_impossible
  .L688:
  .L686:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rax, r8
  mov qword ptr [rbp-56], r9
  .L681:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L682
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L683
  .L682:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorResult
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName_lam684]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L683:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam712
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam712:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam705
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam705:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L706
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L708
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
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
  jmp .L709
  .L708:
  cmp qword ptr [rbp-104], 1
  jne .L710
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_firstModuleOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
  .L710:
  call rt_trap_impossible
  .L711:
  .L709:
  jmp .L707
  .L706:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam712_1]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L707:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam702
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam702:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isEmptyPaths
  test rax, rax
  je .L703
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFamilyQualifiedCtor
  .L703:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickTypeEntries_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_memberLabel
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_entryHits
  mov qword ptr [rbp-112], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam705]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L704:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L701:
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePathPrefixes
  mov qword ptr [rbp-96], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName_lam702]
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
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam730
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam730:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam721
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam721:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-104], 0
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
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L722
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L724
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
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
  jmp .L725
  .L724:
  cmp qword ptr [rbp-96], 1
  jne .L726
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L728
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L729
  .L728:
  mov rax, [rbp-128]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L729:
  jmp .L727
  .L726:
  call rt_trap_impossible
  .L727:
  .L725:
  jmp .L723
  .L722:
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam730_1]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L723:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam714
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam714:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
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
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L715
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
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
  jmp .L716
  .L715:
  cmp qword ptr [rbp-80], 0
  jne .L717
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L719
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeName
  .L719:
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingTypeFromIdx
  mov qword ptr [rbp-136], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam721]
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
  mov rax, [rbp-48]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L720:
  jmp .L718
  .L717:
  call rt_trap_impossible
  .L718:
  .L716:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName:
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
  .L713:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorResult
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName_lam714]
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
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L731:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L732
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
  jmp .L733
  .L732:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isIntrinsicTypeName
  test rax, rax
  je .L734
  mov rax, [rbp-56]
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
  jmp .L735
  .L734:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isTypeFormName
  test rax, rax
  je .L736
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L737
  .L736:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerTypeName
  test rax, rax
  je .L738
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLowerTypeName
  .L738:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveNonLowerTypeName
  .L737:
  .L735:
  .L733:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordDeriving
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordDeriving:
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
  .L740:
  mov rdi, [rbp-56]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Selectors_x46_selectorDerivingName]
  call rt_str_eq
  test rax, rax
  je .L741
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
  jmp .L742
  .L741:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName
  .L742:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDataDeriving
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDataDeriving:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L743:
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Selectors_x46_selectorDerivingName]
  call rt_str_eq
  test rax, rax
  je .L744
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  .L744:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_constraintHeadOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_constraintHeadOf:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L746:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L747
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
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
  jmp .L748
  .L747:
  cmp qword ptr [rbp-32], 4
  jne .L749
  .L747x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L751
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rax, [rbp-112]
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
  jmp .L752
  .L751:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L752:
  jmp .L750
  .L749:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L750:
  .L748:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_normalizeTypeSyntaxNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_normalizeTypeSyntaxNames:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L753:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L754
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L756
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L758
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 2
  jne .L760
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_TupleArity_x46_tupleCtorName
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L761
  .L760:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L761:
  jmp .L759
  .L758:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L759:
  jmp .L757
  .L756:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L757:
  jmp .L755
  .L754:
  cmp qword ptr [rbp-32], 0
  jne .L762
  .L754x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_classify
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L764
  mov rdx, [rbp-272]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 3
  jne .L766
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L767
  .L766:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L767:
  jmp .L765
  .L764:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L765:
  jmp .L763
  .L762:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L763:
  .L755:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName_lam769
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName_lam769:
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L768:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName_lam769]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerIdent
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L770:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerName
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L771:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L772
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L772:
  cmp qword ptr [rbp-32], 0
  jne .L774
  .L772x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerIdent
  test rax, rax
  je .L776
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L777
  .L776:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L777:
  jmp .L775
  .L774:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L775:
  .L773:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_scopeNamesOf
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_scopeNamesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L778:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L779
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
  je .L781
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L782
  .L781:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L778
  .L782:
  jmp .L780
  .L779:
  cmp qword ptr [rbp-40], 0
  jne .L783
  .L779x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L784
  .L783:
  call rt_trap_impossible
  .L784:
  .L780:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_tyShape
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_tyShape:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L785:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 12
  jne .L786
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_44]
  jmp .L787
  .L786:
  cmp rbx, 8
  jne .L788
  .L786x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_45]
  jmp .L789
  .L788:
  cmp rbx, 7
  jne .L790
  .L788x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_46]
  jmp .L791
  .L790:
  cmp rbx, 6
  jne .L792
  .L790x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_47]
  jmp .L793
  .L792:
  cmp rbx, 3
  jne .L794
  .L792x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_48]
  jmp .L795
  .L794:
  cmp rbx, 14
  jne .L796
  .L794x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_49]
  jmp .L797
  .L796:
  cmp rbx, 2
  jne .L798
  .L796x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_50]
  jmp .L799
  .L798:
  cmp rbx, 1
  jne .L800
  .L798x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_51]
  jmp .L801
  .L800:
  cmp rbx, 4
  jne .L802
  .L800x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_52]
  jmp .L803
  .L802:
  test rbx, rbx
  jne .L804
  .L802x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L804:
  lea rax, [rip + .Llit_54]
  .L805:
  .L803:
  .L801:
  .L799:
  .L797:
  .L795:
  .L793:
  .L791:
  .L789:
  .L787:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_invalidTypeExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_invalidTypeExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L806:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_exprSpan
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L807
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L808
  .L807:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L808:
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_tyShape
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_tyShape
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorPairTargets
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorPairTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L809:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L810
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
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L812
  mov rax, 1
  jmp .L813x
  .L812:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_isDataOrRecordCtorTarget
  .L813:
  test rax, rax
  je .L814
  .L813x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorPairTargets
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
  jmp .L815
  .L814:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L809
  .L815:
  jmp .L811
  .L810:
  cmp qword ptr [rbp-40], 0
  jne .L816
  .L810x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L817
  .L816:
  call rt_trap_impossible
  .L817:
  .L811:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam825
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam825:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickCtorOrOver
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam848
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam848:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam841
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam841:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L842
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_suggest
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L844
  mov rsi, [rbp-168]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L845
  .L844:
  sub rsp, 8
  mov rax, [rbp-168]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L845:
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage_2]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_classImportHint
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L846
  mov rsi, [rbp-192]
  mov rdi, [rbp-184]
  mov r11, [rdi]
  call r11
  jmp .L847
  .L846:
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-184]
  call rt_apply
  add rsp, 16
  .L847:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L842:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, [rbp-272]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_unifyEntryPairs
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam848_1]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L843:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam836
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam836:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-232], 0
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
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L837
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L839
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L840
  .L839:
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingTypeFromIdx
  mov qword ptr [rbp-168], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam841]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L840:
  jmp .L838
  .L837:
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorPairTargets
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L849
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickValueOrOver
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L850
  .L849:
  mov rax, [rbp-192]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_valuePairTargets
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L851
  mov rax, [rbp-56]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pickCtorOrOver
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L852
  .L851:
  mov rax, [rbp-56]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_pairExportTarget_1]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-280]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L852:
  .L850:
  .L838:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L818:
  mov rdi, [rbp-64]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L819
  mov rax, [rbp-64]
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
  jmp .L820
  .L819:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L821
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_mangleEntryValue
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L822
  .L821:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_localCtorTargets
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L823
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_ctorCandidates
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam825]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L823:
  cmp qword ptr [rbp-152], 0
  jne .L826
  .L823x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L828
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_mangle
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L829
  .L828:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L830
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualified
  .L830:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isBuiltinName
  test rax, rax
  je .L832
  mov rax, [rbp-64]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L833
  .L832:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isDtPreludeName
  test rax, rax
  je .L834
  mov rax, [rbp-64]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L835
  .L834:
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Modules_x46_modulesExportingValueFromIdx
  mov qword ptr [rbp-352], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal_lam836]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L835:
  .L833:
  .L831:
  .L829:
  jmp .L827
  .L826:
  call rt_trap_impossible
  .L827:
  .L824:
  .L822:
  .L820:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr_lam885
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr_lam885:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr_lam862
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr_lam862:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L863
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L864
  .L863:
  cmp qword ptr [rbp-112], 0
  jne .L865
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L867
  mov rdi, [rbp-32]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_mangleEntryValue
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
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
  jmp .L868
  .L867:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isBuiltinName
  test rax, rax
  je .L869
  mov rax, [rbp-80]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-72]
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
  mov rax, rdx
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L870
  .L869:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_startsUpperName
  test rax, rax
  je .L871
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDotted
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 0
  jne .L873
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L874
  .L873:
  cmp qword ptr [rbp-320], 1
  jne .L875
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dottedFieldSelector
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L877
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L878
  .L877:
  cmp qword ptr [rbp-392], 0
  jne .L879
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L881
  mov rsi, [rbp-432]
  mov rdi, [rbp-424]
  mov r11, [rdi]
  call r11
  jmp .L882
  .L881:
  sub rsp, 8
  mov rax, [rbp-432]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-424]
  call rt_apply
  add rsp, 16
  .L882:
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  jmp .L880
  .L879:
  call rt_trap_impossible
  .L880:
  .L878:
  jmp .L876
  .L875:
  call rt_trap_impossible
  .L876:
  .L874:
  jmp .L872
  .L871:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L883
  mov rsi, [rbp-496]
  mov rdi, [rbp-488]
  mov r11, [rdi]
  call r11
  jmp .L884
  .L883:
  sub rsp, 8
  mov rax, [rbp-496]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-488]
  call rt_apply
  add rsp, 16
  .L884:
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-560], rax
  sub rsp, 8
  mov rax, [rbp-560]
  push rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov rdx, [rbp-528]
  mov rcx, [rbp-536]
  mov r8, [rbp-544]
  mov r9, [rbp-552]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal
  add rsp, 16
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-576], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr_lam885]
  mov rdx, [rbp-584]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L872:
  .L870:
  .L868:
  jmp .L866
  .L865:
  call rt_trap_impossible
  .L866:
  .L864:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 304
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
  .L853:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L854
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L854:
  cmp qword ptr [rbp-96], 1
  jne .L856
  .L854x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L858
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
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
  jmp .L859
  .L858:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L860
  mov rsi, [rbp-200]
  mov rdi, [rbp-192]
  mov r11, [rdi]
  call r11
  jmp .L861
  .L860:
  sub rsp, 8
  mov rax, [rbp-200]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-192]
  call rt_apply
  add rsp, 16
  .L861:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov rdx, [rbp-240]
  mov rcx, [rbp-248]
  mov r8, [rbp-264]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveQualifiedPath
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-288], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr_lam862]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L859:
  jmp .L857
  .L856:
  call rt_trap_impossible
  .L857:
  .L855:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBindTry
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBindTry:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-112], 0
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
  .L886:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L887
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L889
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L891
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r11, [rdi]
  call r11
  jmp .L892
  .L891:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L892:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-200], rax
  sub rsp, 8
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal
  add rsp, 16
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L889:
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-264], rax
  sub rsp, 8
  mov rax, [rbp-264]
  push rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  mov r8, [rbp-248]
  mov r9, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal
  add rsp, 16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L893
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L894
  .L893:
  cmp qword ptr [rbp-280], 1
  jne .L895
  .L893x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], rax
  jmp .L886
  .L895:
  call rt_trap_impossible
  .L896:
  .L894:
  .L890:
  jmp .L888
  .L887:
  cmp qword ptr [rbp-88], 0
  jne .L897
  .L887x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1
  .L897:
  call rt_trap_impossible
  .L898:
  .L888:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBind
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBind:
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
  .L899:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_doBindNameCandidates]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBindTry
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig_lam903
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig_lam903:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-168], 0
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
  .L900:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L901
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx]
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig_lam903]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L901:
  cmp qword ptr [rbp-88], 0
  jne .L904
  .L901x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L905
  .L904:
  call rt_trap_impossible
  .L905:
  .L902:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam909
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam909:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  push rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam910
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam910:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam913
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam913:
  push rbp
  mov rbp, rsp
  sub rsp, 48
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
  mov qword ptr [rbp-32], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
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
  .L906:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L907
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam909]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam910_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L907:
  cmp qword ptr [rbp-88], 0
  jne .L911
  .L907x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue_lam913_1]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L911:
  call rt_trap_impossible
  .L912:
  .L908:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause_lam918
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause_lam918:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause_lam917
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause_lam917:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-80], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-88], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause_lam918]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause:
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
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L914:
  test rbx, rbx
  jg .L915
  .L914x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L915:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalPats
  add rsp, 16
  mov qword ptr [rbp-152], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLocalClause_lam917]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLet
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLet:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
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
  mov qword ptr [rbp-88], rax
  .L919:
  test rbx, rbx
  jg .L920
  .L919x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L920:
  mov rax, [rbp-72]
  test rax, rax
  je .L922
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp+40], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet
  .L922:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp+40], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r8, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r9, [rbp-216]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam929
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam929:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-24], 0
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam935
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam935:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam934
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam934:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-112], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-120], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-208], rax
  sub rsp, 8
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq
  add rsp, 32
  mov qword ptr [rbp-216], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam935]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam933
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam933:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  sub rsp, 8
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
  add rsp, 16
  mov qword ptr [rbp-176], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam934]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam932
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam932:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-168], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue
  add rsp, 16
  mov qword ptr [rbp-176], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam933]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L924:
  test rbx, rbx
  jg .L925
  .L924x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L925:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L927
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam929_1]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L927:
  cmp qword ptr [rbp-104], 1
  jne .L930
  .L927x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  push rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  push rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r8, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r9, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig
  add rsp, 16
  mov qword ptr [rbp-280], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLetSeq_lam932]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L930:
  call rt_trap_impossible
  .L931:
  .L928:
  .L926:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet_lam942
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet_lam942:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet_lam941
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet_lam941:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  push rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet_lam942]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L936:
  test rbx, rbx
  jg .L937
  .L936x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L937:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_collectRecBinds
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L939
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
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
  mov rax, [rbp-152]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  push rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues
  add rsp, 16
  mov qword ptr [rbp-224], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecLet_lam941]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L939:
  cmp qword ptr [rbp-112], 1
  jne .L943
  .L939x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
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
  jmp .L944
  .L943:
  call rt_trap_impossible
  .L944:
  .L940:
  .L938:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam952
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam952:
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
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam951
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam951:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam952]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam950
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam950:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  push rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam951]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L945:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L946
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  test rbx, rbx
  jg .L948
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L948:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  push rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  push rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r8, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r9, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig
  add rsp, 16
  mov qword ptr [rbp-192], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecValues_lam950]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L946:
  cmp qword ptr [rbp-88], 0
  jne .L953
  .L946x:
  test rbx, rbx
  jg .L955
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L955:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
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
  .L956:
  jmp .L954
  .L953:
  call rt_trap_impossible
  .L954:
  .L947:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L957:
  test rbx, rbx
  jg .L958
  .L957x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L958:
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_normalizeSyntaxNames
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L960
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-72], rax
  jmp .L957
  .L960:
  cmp qword ptr [rbp-96], 0
  jne .L962
  .L960x:
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp+40], rax
  mov rdi, r11
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw
  .L962:
  call rt_trap_impossible
  .L963:
  .L961:
  .L959:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam989
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam989:
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkDebugConstruct
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1000
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1000:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_lowerTemplate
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1007
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1007:
  push rbp
  mov rbp, rsp
  sub rsp, 208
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1008
  sub rsp, 8
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1009
  .L1008:
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 48
  .L1009:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1020
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1020:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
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
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1042
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1042:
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
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1039
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1039:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 7
  jne .L1040
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1041
  .L1040:
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 7
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 64
  .L1041:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapFieldExprs
  mov qword ptr [rbp-176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1042]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L964:
  test r12, r12
  jg .L965
  .L964x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L965:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L967
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isHoleName
  test rax, rax
  je .L969
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L970
  .L969:
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L971
  mov rax, [rbp-104]
  mov rax, [rax]
  mov qword ptr [rbp-176], rax
  mov rax, 1
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_gt_int
  jmp .L972
  .L971:
  mov rax, 0
  .L972:
  test rax, rax
  je .L973
  .L972x:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_hiddenRef
  .L973:
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
  test rax, rax
  je .L975
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L976
  .L975:
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName
  test rax, rax
  je .L977
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L977:
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
  test rax, rax
  je .L979
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isAllowedInternalName
  test rax, rax
  je .L981
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L982
  .L981:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L983
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r11, [rdi]
  call r11
  jmp .L984
  .L983:
  sub rsp, 8
  mov rax, [rbp-304]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-296]
  call rt_apply
  add rsp, 16
  .L984:
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L982:
  jmp .L980
  .L979:
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L985
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rcx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov r8, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r9, [rbp-400]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedExpr
  .L985:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L987
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r11, [rdi]
  call r11
  jmp .L988
  .L987:
  sub rsp, 8
  mov rax, [rbp-432]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-424]
  call rt_apply
  add rsp, 16
  .L988:
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-496], rax
  sub rsp, 8
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  push rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rcx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r8, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov r9, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal
  add rsp, 16
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-512], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam989]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L980:
  .L978:
  .L976:
  .L974:
  .L970:
  jmp .L968
  .L967:
  cmp rbx, 1
  jne .L990
  .L967x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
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
  jmp .L991
  .L990:
  cmp rbx, 2
  jne .L992
  .L990x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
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
  jmp .L993
  .L992:
  cmp rbx, 14
  jne .L994
  .L992x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L995
  .L994:
  cmp rbx, 13
  jne .L996
  .L994x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-720], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-720]
  mov rax, [rax+8]
  cmp rax, 7
  jne .L998
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  push rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  push rax
  mov rsi, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rcx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov r8, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov r9, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L999
  .L998:
  sub rsp, 8
  mov rax, [rbp-776]
  push rax
  mov rax, [rbp-768]
  push rax
  mov rax, [rbp-760]
  push rax
  mov rax, [rbp-752]
  push rax
  mov rax, [rbp-744]
  push rax
  mov rax, [rbp-736]
  push rax
  mov rax, [rbp-728]
  push rax
  mov rdx, rsp
  mov rsi, 7
  mov rdi, [rbp-720]
  call rt_apply
  add rsp, 64
  .L999:
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapInterpExpr
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1000]
  mov rdx, [rbp-808]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L996:
  cmp rbx, 3
  jne .L1001
  .L996x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-840], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-848]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1003
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov r11, [rdi]
  call r11
  jmp .L1004
  .L1003:
  sub rsp, 8
  mov rax, [rbp-856]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-848]
  call rt_apply
  add rsp, 16
  .L1004:
  mov qword ptr [rbp-864], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder_2]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-872]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1005
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov r11, [rdi]
  call r11
  jmp .L1006
  .L1005:
  sub rsp, 8
  mov rax, [rbp-880]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-872]
  call rt_apply
  add rsp, 16
  .L1006:
  mov qword ptr [rbp-888], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, rax
  mov qword ptr [rbp-904], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-928], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-936], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1007]
  mov rdx, [rbp-936]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1001:
  cmp rbx, 4
  jne .L1010
  .L1001x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-968], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-976], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1012
  sub rsp, 8
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  push rax
  mov rsi, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rcx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov r8, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov r9, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1013
  .L1012:
  mov rax, [rbp-1024]
  push rax
  mov rax, [rbp-1016]
  push rax
  mov rax, [rbp-1008]
  push rax
  mov rax, [rbp-1000]
  push rax
  mov rax, [rbp-992]
  push rax
  mov rax, [rbp-984]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-976]
  call rt_apply
  add rsp, 48
  .L1013:
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
  .L1010:
  cmp rbx, 5
  jne .L1014
  .L1010x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-1128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-1136], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1136]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1016
  sub rsp, 8
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  push rax
  mov rsi, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rcx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov r8, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov r9, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1017
  .L1016:
  mov rax, [rbp-1184]
  push rax
  mov rax, [rbp-1176]
  push rax
  mov rax, [rbp-1168]
  push rax
  mov rax, [rbp-1160]
  push rax
  mov rax, [rbp-1152]
  push rax
  mov rax, [rbp-1144]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-1136]
  call rt_apply
  add rsp, 48
  .L1017:
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
  .L1014:
  cmp rbx, 6
  jne .L1018
  .L1014x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1296], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  push rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  push rax
  mov rax, [rbp-1360]
  push rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  push rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rcx, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov r8, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov r9, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveLet
  add rsp, 32
  mov qword ptr [rbp-1384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1020]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1018:
  cmp rbx, 7
  jne .L1021
  .L1018x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1424], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-1432], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1432]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1023
  sub rsp, 8
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  push rax
  mov rsi, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rcx, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov r8, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov r9, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdi, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1024
  .L1023:
  mov rax, [rbp-1480]
  push rax
  mov rax, [rbp-1472]
  push rax
  mov rax, [rbp-1464]
  push rax
  mov rax, [rbp-1456]
  push rax
  mov rax, [rbp-1448]
  push rax
  mov rax, [rbp-1440]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-1432]
  call rt_apply
  add rsp, 48
  .L1024:
  mov qword ptr [rbp-1488], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern_7]
  mov qword ptr [rbp-1496], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1496]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1025
  sub rsp, 8
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  push rax
  mov rsi, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rcx, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov r8, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov r9, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1026
  .L1025:
  mov rax, [rbp-1544]
  push rax
  mov rax, [rbp-1536]
  push rax
  mov rax, [rbp-1528]
  push rax
  mov rax, [rbp-1520]
  push rax
  mov rax, [rbp-1512]
  push rax
  mov rax, [rbp-1504]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-1496]
  call rt_apply
  add rsp, 48
  .L1026:
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1584], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rsi, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExprPat
  .L1021:
  cmp rbx, 8
  jne .L1027
  .L1021x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-1640], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1640]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1029
  sub rsp, 8
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  push rax
  mov rsi, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rcx, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov r8, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov r9, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdi, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1030
  .L1029:
  mov rax, [rbp-1688]
  push rax
  mov rax, [rbp-1680]
  push rax
  mov rax, [rbp-1672]
  push rax
  mov rax, [rbp-1664]
  push rax
  mov rax, [rbp-1656]
  push rax
  mov rax, [rbp-1648]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-1640]
  call rt_apply
  add rsp, 48
  .L1030:
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rsi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
  .L1027:
  cmp rbx, 9
  jne .L1031
  .L1027x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1760], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1768], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1776], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-1784], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-1784]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1033
  sub rsp, 8
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  push rax
  mov rsi, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rcx, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov r8, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov r9, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdi, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1034
  .L1033:
  mov rax, [rbp-1832]
  push rax
  mov rax, [rbp-1824]
  push rax
  mov rax, [rbp-1816]
  push rax
  mov rax, [rbp-1808]
  push rax
  mov rax, [rbp-1800]
  push rax
  mov rax, [rbp-1792]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-1784]
  call rt_apply
  add rsp, 48
  .L1034:
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1872], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rsi, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
  .L1031:
  cmp rbx, 10
  jne .L1035
  .L1031x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1896], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1904], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1912], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1912]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1920]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1037
  mov rsi, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rdi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov r11, [rdi]
  call r11
  jmp .L1038
  .L1037:
  sub rsp, 8
  mov rax, [rbp-1928]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-1920]
  call rt_apply
  add rsp, 16
  .L1038:
  mov qword ptr [rbp-1936], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtor
  mov qword ptr [rbp-1944], rax
  mov rdi, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rsi, rax
  mov qword ptr [rbp-1944], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-1952], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-1960], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExprRaw_lam1039]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  mov rdi, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1035:
  cmp rbx, 11
  jne .L1043
  .L1035x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1976], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1984], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1992], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr_8]
  mov qword ptr [rbp-2000], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-2000]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1045
  sub rsp, 8
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  push rax
  mov rsi, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rcx, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov r8, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov r9, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdi, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1046
  .L1045:
  mov rax, [rbp-2048]
  push rax
  mov rax, [rbp-2040]
  push rax
  mov rax, [rbp-2032]
  push rax
  mov rax, [rbp-2024]
  push rax
  mov rax, [rbp-2016]
  push rax
  mov rax, [rbp-2008]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-2000]
  call rt_apply
  add rsp, 48
  .L1046:
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2088], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2104], rax
  mov rdi, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rsi, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_mapScopedExpr
  .L1043:
  cmp rbx, 12
  jne .L1047
  .L1043x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2112], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2120], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-2168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2184], rax
  mov rdi, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-2192], rax
  sub rsp, 8
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  push rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  push rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  push rax
  mov rdi, [rbp-2128]
  mov rsi, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rdx, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rcx, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov r8, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov r9, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo
  add rsp, 32
  jmp .L1048
  .L1047:
  call rt_trap_impossible
  .L1048:
  .L1044:
  .L1036:
  .L1032:
  .L1028:
  .L1022:
  .L1019:
  .L1015:
  .L1011:
  .L1002:
  .L997:
  .L995:
  .L993:
  .L991:
  .L968:
  .L966:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo_lam1058
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo_lam1058:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rax, rsi
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo_lam1059
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo_lam1059:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rax, rsi
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L1049:
  test rbx, rbx
  jg .L1050
  .L1049x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L1050:
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1052
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1054
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1056
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r8, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r9, [rbp-216]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  .L1056:
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-288], rax
  sub rsp, 8
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  push rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r8, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r9, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBind
  add rsp, 16
  mov qword ptr [rbp-296], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo_lam1058]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1054:
  mov rax, [rbp-80]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-368], rax
  sub rsp, 8
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  push rax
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
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoBind
  add rsp, 16
  mov qword ptr [rbp-376], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDo_lam1059]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1055:
  jmp .L1053
  .L1052:
  cmp qword ptr [rbp-104], 0
  jne .L1060
  .L1052x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErr0At
  .L1060:
  call rt_trap_impossible
  .L1061:
  .L1053:
  .L1051:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1072
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1072:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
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
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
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
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1071
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1071:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  push rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov qword ptr [rbp-192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1072]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1076
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1076:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanAtName
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-232], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-312], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1075
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1075:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-224], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  push rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r9, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov qword ptr [rbp-232], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1076]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1079
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1079:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-448], 0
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_doPatternBinderName]
  mov qword ptr [rbp-192], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_noNodeRef]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-416], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1078
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1078:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  push rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  push rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r9, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov qword ptr [rbp-208], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1079]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1077
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1077:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-112], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-120], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  push rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-208], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1078]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+112], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1083
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1083:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1082
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1082:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-208], 0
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
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-112], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  push rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r8, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r9, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1083]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1089
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1089:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_reservedText
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEmpty]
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
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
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
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1088
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1088:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  push rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
  add rsp, 32
  mov qword ptr [rbp-192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1089]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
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
  mov qword ptr [rbp-88], rax
  .L1062:
  test rbx, rbx
  jg .L1063
  .L1062x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L1063:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1065
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L1067
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 2
  jne .L1069
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  push rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r9, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-264], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1071]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1069:
  cmp qword ptr [rbp-184], 0
  jne .L1073
  .L1069x:
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  push rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r8, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r9, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-368], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-376], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1075]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+112], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1073:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-440], rax
  sub rsp, 8
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  push rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov r8, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r9, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
  add rsp, 16
  mov qword ptr [rbp-448], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1077]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1067:
  cmp r12, 2
  jne .L1080
  .L1067x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  push rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  push rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rcx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov r8, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov r9, [rbp-528]
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet
  add rsp, 16
  mov qword ptr [rbp-552], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1082]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1080:
  cmp r12, 1
  jne .L1084
  .L1080x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 0
  jne .L1086
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rcx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov r8, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov r9, [rbp-648]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  .L1086:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  push rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  push rax
  mov rdi, [rbp-672]
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rcx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov r8, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r9, [rbp-712]
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-736], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-744], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoChain_lam1088]
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1084:
  call rt_trap_impossible
  .L1085:
  .L1081:
  .L1068:
  jmp .L1066
  .L1065:
  cmp qword ptr [rbp-112], 0
  jne .L1090
  .L1065x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-760], rax
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psErr0At
  .L1090:
  call rt_trap_impossible
  .L1091:
  .L1066:
  .L1064:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1102
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1102:
  push rbp
  mov rbp, rsp
  sub rsp, 192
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
  mov qword ptr [rbp-64], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1101
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1101:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-112], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  push rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  push rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r8, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r9, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet
  add rsp, 16
  mov qword ptr [rbp-200], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1102]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1100
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1100:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  sub rsp, 8
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1101]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1099
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1099:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  push rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingValue
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1100]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L1092:
  test rbx, rbx
  jg .L1093
  .L1092x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L1093:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1095
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L1096
  .L1095:
  cmp qword ptr [rbp-96], 1
  jne .L1097
  .L1095x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+16]
  push rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  push rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r8, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r9, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveBindingSig
  add rsp, 16
  mov qword ptr [rbp-248], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDoLet_lam1099]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1097:
  call rt_trap_impossible
  .L1098:
  .L1096:
  .L1094:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_typeProjectionBase
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_typeProjectionBase:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L1103:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveGlobal
  add rsp, 16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L1104
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L1105
  .L1104:
  cmp qword ptr [rbp-136], 1
  jne .L1106
  .L1104x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  jmp .L1107
  .L1106:
  call rt_trap_impossible
  .L1107:
  .L1105:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 496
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
  .L1108:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1109
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L1109:
  cmp qword ptr [rbp-88], 1
  jne .L1111
  .L1109x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L1113
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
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
  jmp .L1114
  .L1113:
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isLowerTypeName
  test rax, rax
  je .L1115
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dottedFieldSelector
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L1117
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1118
  .L1117:
  cmp qword ptr [rbp-192], 0
  jne .L1119
  .L1117x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-272], rax
  sub rsp, 8
  mov rax, [rbp-272]
  push rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov rdx, [rbp-240]
  mov rcx, [rbp-248]
  mov r8, [rbp-256]
  mov r9, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_typeProjectionBase
  add rsp, 16
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-112]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_foldFieldChain
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1120
  .L1119:
  call rt_trap_impossible
  .L1120:
  .L1118:
  jmp .L1116
  .L1115:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L1121
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1122
  .L1121:
  cmp qword ptr [rbp-352], 1
  jne .L1123
  .L1121x:
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_dottedFieldSelector
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 1
  jne .L1125
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1126
  .L1125:
  cmp qword ptr [rbp-424], 0
  jne .L1127
  .L1125x:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1129
  mov rsi, [rbp-464]
  mov rdi, [rbp-456]
  mov r11, [rdi]
  call r11
  jmp .L1130
  .L1129:
  sub rsp, 8
  mov rax, [rbp-464]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-456]
  call rt_apply
  add rsp, 16
  .L1130:
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L1127:
  call rt_trap_impossible
  .L1128:
  .L1126:
  jmp .L1124
  .L1123:
  call rt_trap_impossible
  .L1124:
  .L1122:
  .L1116:
  .L1114:
  jmp .L1112
  .L1111:
  call rt_trap_impossible
  .L1112:
  .L1110:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L1131:
  test rbx, rbx
  jg .L1132
  .L1131x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L1132:
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_normalizeTypeSyntaxNames
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1134
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-72], rax
  jmp .L1131
  .L1134:
  cmp qword ptr [rbp-96], 0
  jne .L1136
  .L1134x:
  mov r11, rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp+40], rax
  mov rdi, r11
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw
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
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1144
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1144:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1143
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1143:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  push rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r8, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r9, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped
  add rsp, 16
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1144]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1169
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1169:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L1138:
  test r12, r12
  jg .L1139
  .L1138x:
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L1139:
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L1141
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-144], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped
  add rsp, 16
  mov qword ptr [rbp-216], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1143]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1141:
  cmp rbx, 4
  jne .L1145
  .L1141x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 0
  jne .L1147
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isUniverseName
  test rax, rax
  je .L1149
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L1150
  .L1149:
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  push rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  push rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  push rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r8, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r9, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp
  add rsp, 32
  .L1150:
  jmp .L1148
  .L1147:
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  push rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  push rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  push rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov r8, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r9, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp
  add rsp, 32
  .L1148:
  jmp .L1146
  .L1145:
  test rbx, rbx
  jne .L1151
  .L1145x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L1153
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L1154
  .L1153:
  mov rdi, [rbp-472]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroRefName
  test rax, rax
  je .L1155
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_macroRefTarget
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L1156
  .L1155:
  mov rdi, [rbp-472]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isMacroSyntaxName
  test rax, rax
  je .L1157
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-560], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L1157:
  mov rdi, [rbp-472]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
  test rax, rax
  je .L1159
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-472]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isAllowedInternalName
  test rax, rax
  je .L1161
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L1162
  .L1161:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-584]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1163
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov r11, [rdi]
  call r11
  jmp .L1164
  .L1163:
  sub rsp, 8
  mov rax, [rbp-592]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-584]
  call rt_apply
  add rsp, 16
  .L1164:
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L1162:
  jmp .L1160
  .L1159:
  mov rdi, [rbp-472]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_containsDot
  test rax, rax
  je .L1165
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rcx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov r8, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov r9, [rbp-688]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDottedTypeExpr
  .L1165:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-480]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-712]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1167
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov r11, [rdi]
  call r11
  jmp .L1168
  .L1167:
  sub rsp, 8
  mov rax, [rbp-720]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-712]
  call rt_apply
  add rsp, 16
  .L1168:
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r8, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r9, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScopedRaw_lam1169]
  mov rdx, [rbp-752]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1160:
  .L1158:
  .L1156:
  .L1154:
  jmp .L1152
  .L1151:
  cmp rbx, 2
  jne .L1170
  .L1151x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  jmp .L1171
  .L1170:
  cmp rbx, 1
  jne .L1172
  .L1170x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L1173
  .L1172:
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_invalidTypeExpr
  .L1173:
  .L1171:
  .L1152:
  .L1146:
  .L1142:
  .L1140:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1176
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1176:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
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
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  push rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1177
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1177:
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
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1175
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1175:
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1176]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1177]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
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
  .L1174:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  push rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped
  add rsp, 16
  mov qword ptr [rbp-160], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeApp_lam1175]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L1178:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExprScoped
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveConstraintExpr
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveConstraintExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1179:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_constraintHeadOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1180
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeName
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1182
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_exprSpan
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1184
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L1185
  .L1184:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L1185:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L1182:
  cmp qword ptr [rbp-96], 0
  jne .L1186
  .L1182x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-232], rax
  sub rsp, 8
  mov rax, [rbp-232]
  push rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, [rbp-208]
  mov r8, [rbp-216]
  mov r9, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  jmp .L1187
  .L1186:
  call rt_trap_impossible
  .L1187:
  .L1183:
  jmp .L1181
  .L1180:
  cmp qword ptr [rbp-72], 0
  jne .L1188
  .L1180x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-288], rax
  sub rsp, 8
  mov rax, [rbp-288]
  push rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rcx, [rbp-264]
  mov r8, [rbp-272]
  mov r9, [rbp-280]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  jmp .L1189
  .L1188:
  call rt_trap_impossible
  .L1189:
  .L1181:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_lam1194
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_lam1194:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_lam1193
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_lam1193:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-144], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_lam1194]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L1190:
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1191
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L1192
  .L1191:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L1192:
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  mov rcx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorDecl
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-144], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_lam1193]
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
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_lam1199
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_lam1199:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_lam1198
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_lam1198:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_lam1199]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1195:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1196
  mov rsi, [rbp-104]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L1197
  .L1196:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L1197:
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkBinder
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-128], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_lam1198]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_lam1204
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_lam1204:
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
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_lam1203
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_lam1203:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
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
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_lam1204]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1200:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1201
  mov rsi, [rbp-104]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L1202
  .L1201:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L1202:
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopName
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-128], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_lam1203]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1214
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1214:
  push rbp
  mov rbp, rsp
  sub rsp, 112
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
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1213
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1213:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1214]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1210
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1210:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern_7]
  mov qword ptr [rbp-96], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1211
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov r9, [rbp-136]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1212
  .L1211:
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 48
  .L1212:
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-168], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1213]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1220
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1220:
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
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rax
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveConstraintExpr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1222
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1222:
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1221
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1221:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-144], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1222]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1219
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1219:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-88], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1220]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-120], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1221]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod:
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
  .L1205:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L1206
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
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1208
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L1209
  .L1208:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L1209:
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-144], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1210]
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
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1206:
  cmp qword ptr [rbp-72], 3
  jne .L1215
  .L1206x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1217
  mov rsi, [rbp-208]
  mov rdi, [rbp-200]
  mov r11, [rdi]
  call r11
  jmp .L1218
  .L1217:
  sub rsp, 8
  mov rax, [rbp-208]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-200]
  call rt_apply
  add rsp, 16
  .L1218:
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_checkTopName
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-232], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-240], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_lam1219]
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
  mov rax, [rbp-40]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1215:
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDataDeriving
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDataDeriving:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDataDeriving
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1235
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1235:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, rsi
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1232
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1232:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov rax, [rdi+120]
  mov qword ptr [rbp-120], rax
  mov rax, [rdi+128]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDataDeriving_7]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1233
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov r9, [rbp-184]
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1234
  .L1233:
  mov rax, [rbp-192]
  push rax
  mov rax, [rbp-184]
  push rax
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 48
  .L1234:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-216], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1235]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1229
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1229:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov rax, [rdi+120]
  mov qword ptr [rbp-120], rax
  mov rax, [rdi+128]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveCtorSpec_7]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1230
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov r9, [rbp-184]
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1231
  .L1230:
  mov rax, [rbp-192]
  push rax
  mov rax, [rbp-184]
  push rax
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-160]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 48
  .L1231:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-216], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1232]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1228
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1228:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov rax, [rdi+120]
  mov qword ptr [rbp-120], rax
  mov rax, [rdi+128]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-192], rax
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  mov r8, [rbp-176]
  mov r9, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-200], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1229]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordDeriving
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordDeriving:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordDeriving
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1246
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1246:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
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
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1243
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1243:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordDeriving_6]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 5
  jne .L1244
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, [rbp-152]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L1245
  .L1244:
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 5
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 48
  .L1245:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-176], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1246]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1240
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1240:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov rax, [rdi+96]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveRecordField_6]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 5
  jne .L1241
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, [rbp-152]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L1242
  .L1241:
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 5
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 48
  .L1242:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-176], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1243]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1252
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1252:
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
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rax
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveConstraintExpr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1256
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1256:
  push rbp
  mov rbp, rsp
  sub rsp, 112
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1253
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1253:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveClassMethod_6]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 5
  jne .L1254
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov r9, [rbp-136]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L1255
  .L1254:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 5
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 48
  .L1255:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1256]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1251
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1251:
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1252]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-120], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1253]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1259
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1259:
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
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rax
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveConstraintExpr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1264
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1264:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1261
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1261:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveInstanceMethod_6]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 5
  jne .L1262
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L1263
  .L1262:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 5
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 48
  .L1263:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-152], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1264]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1260
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1260:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-144], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1261]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1270
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1270:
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
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rax
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveConstraintExpr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1272
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1272:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1271
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1271:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-144], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1272]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1269
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1269:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1270]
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-112], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1271]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1278
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1278:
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
  mov rax, rsi
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1277
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1277:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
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
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1278]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1284
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1284:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1283
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1283:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeExpr
  add rsp, 16
  mov qword ptr [rbp-144], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1284]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1293
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1293:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1292
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1292:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-152]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1293]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1289
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1289:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern_7]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1290
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1291
  .L1290:
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 48
  .L1291:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-160], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1292]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 848
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1223:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L1224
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
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+72]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+80]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1226
  mov rsi, [rbp-168]
  mov rdi, [rbp-160]
  mov r11, [rdi]
  call r11
  jmp .L1227
  .L1226:
  sub rsp, 8
  mov rax, [rbp-168]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-160]
  call rt_apply
  add rsp, 16
  .L1227:
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-192], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1228]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1224:
  cmp rbx, 5
  jne .L1236
  .L1224x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1238
  mov rsi, [rbp-280]
  mov rdi, [rbp-272]
  mov r11, [rdi]
  call r11
  jmp .L1239
  .L1238:
  sub rsp, 8
  mov rax, [rbp-280]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-272]
  call rt_apply
  add rsp, 16
  .L1239:
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-304], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1240]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1236:
  cmp rbx, 6
  jne .L1247
  .L1236x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1249
  mov rsi, [rbp-376]
  mov rdi, [rbp-368]
  mov r11, [rdi]
  call r11
  jmp .L1250
  .L1249:
  sub rsp, 8
  mov rax, [rbp-376]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-368]
  call rt_apply
  add rsp, 16
  .L1250:
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-328]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTypeTopName
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-400], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-408], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1251]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1247:
  cmp rbx, 7
  jne .L1257
  .L1247x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1259]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-464], rdx
  mov rax, [rbp-424]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-480], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-488], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1260]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1257:
  cmp rbx, 3
  jne .L1265
  .L1257x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-528], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-536]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1267
  mov rsi, [rbp-544]
  mov rdi, [rbp-536]
  mov r11, [rdi]
  call r11
  jmp .L1268
  .L1267:
  sub rsp, 8
  mov rax, [rbp-544]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-536]
  call rt_apply
  add rsp, 16
  .L1268:
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-504]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-568], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-576], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1269]
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1265:
  cmp rbx, 1
  jne .L1273
  .L1265x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1275
  mov rsi, [rbp-624]
  mov rdi, [rbp-616]
  mov r11, [rdi]
  call r11
  jmp .L1276
  .L1275:
  sub rsp, 8
  mov rax, [rbp-624]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-616]
  call rt_apply
  add rsp, 16
  .L1276:
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-592]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-648], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-656], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1277]
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1273:
  cmp rbx, 2
  jne .L1279
  .L1273x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-704]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1281
  mov rsi, [rbp-712]
  mov rdi, [rbp-704]
  mov r11, [rdi]
  call r11
  jmp .L1282
  .L1281:
  sub rsp, 8
  mov rax, [rbp-712]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-704]
  call rt_apply
  add rsp, 16
  .L1282:
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-672]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-736], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-744], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1283]
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1279:
  cmp rbx, 4
  jne .L1285
  .L1279x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-784], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-792]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1287
  mov rsi, [rbp-800]
  mov rdi, [rbp-792]
  mov r11, [rdi]
  call r11
  jmp .L1288
  .L1287:
  sub rsp, 8
  mov rax, [rbp-800]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-792]
  call rt_apply
  add rsp, 16
  .L1288:
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-760]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-824], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-832], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl_lam1289]
  mov rdx, [rbp-832]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-824]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1285:
  call rt_trap_impossible
  .L1286:
  .L1280:
  .L1274:
  .L1266:
  .L1258:
  .L1248:
  .L1237:
  .L1225:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1303
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1303:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1302
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1302:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-152], rax
  mov rax, rsi
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_scopeNamesOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-184]
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov r9, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveExpr
  add rsp, 16
  mov qword ptr [rbp-200], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1303]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1299
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1299:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rdi+88]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolvePattern_7]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveFuelBound]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1300
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov r9, [rbp-144]
  mov rdi, [rbp-104]
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1301
  .L1300:
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 48
  .L1301:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-176], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1302]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes:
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
  mov qword ptr [rbp-64], rax
  .L1294:
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 4
  jne .L1295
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
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan_2]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1297
  mov rsi, [rbp-128]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L1298
  .L1297:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L1298:
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveTopValueName
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  mov qword ptr [rbp-152], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_lam1299]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1295:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDecl
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitBinderDomainNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitBinderDomainNames:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowFamilyName]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isImplicitBinderDomain
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isImplicitBinderDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1304:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1305
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitBinderDomainNames]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  .L1305:
  mov rax, 0
  .L1306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_leadingImplicitNames
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_leadingImplicitNames:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L1307:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L1308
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
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+48]
  mov rax, [rbp-48]
  test rax, rax
  je .L1310
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1312
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L1307
  .L1312:
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_isImplicitBinderDomain
  test rax, rax
  je .L1314
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_leadingImplicitNames
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1315
  .L1314:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L1307
  .L1315:
  .L1313:
  jmp .L1311
  .L1310:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1311:
  jmp .L1309
  .L1308:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1309:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitScopeTable
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitScopeTable:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L1316:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1317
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
  jne .L1319
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_leadingImplicitNames
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_exprLowerNames_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L1321
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1316
  .L1321:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitScopeTable
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1322:
  jmp .L1320
  .L1319:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1316
  .L1320:
  jmp .L1318
  .L1317:
  cmp qword ptr [rbp-32], 0
  jne .L1323
  .L1317x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L1324
  .L1323:
  call rt_trap_impossible
  .L1324:
  .L1318:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes
vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveProgram
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveProgram:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1325:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_implicitScopeTable
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveDeclWithImplicitScopes_7]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 6
  jne .L1326
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  add rsp, 16
  jmp .L1327
  .L1326:
  mov rax, [rbp-120]
  push rax
  mov rax, [rbp-112]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 6
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 48
  .L1327:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
.globl vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveEntry
vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveEntry:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1328:
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov rcx, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_namespacesOfWith
  mov qword ptr [rbp-88], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-88]
  mov rax, [rdx+80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-96]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-200]
  mov r8, [rbp-208]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Loader_x46_Resolve_x46_resolveProgram
.section .note.GNU-stack,"",@progbits
