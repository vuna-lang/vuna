.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 4
  .ascii "url:"
.Llit_1:
  .quad 4
  .ascii "git:"
.Llit_2:
  .quad 1
  .ascii "@"
.Llit_3:
  .quad 5
  .ascii "path:"
.Llit_4:
  .quad 6
  .ascii "layers"
.Llit_5:
  .quad 12
  .ascii "dependencies"
.Llit_6:
  .quad 4
  .ascii "lint"
.Llit_7:
  .quad 4
  .ascii "test"
.Llit_8:
  .quad 0
  .ascii ""
.Llit_9:
  .quad 7
  .ascii "package"
.Llit_10:
  .quad 4
  .ascii "name"
.Llit_11:
  .quad 16
  .ascii "implicit-prelude"
.Llit_12:
  .quad 9
  .ascii "workspace"
.Llit_13:
  .quad 7
  .ascii "members"
.Llit_14:
  .quad 6
  .ascii "export"
.Llit_15:
  .quad 7
  .ascii "modules"
.Llit_16:
  .quad 11
  .ascii "diagnostics"
.Llit_17:
  .quad 6
  .ascii "format"
.Llit_18:
  .quad 8
  .ascii "warnings"
.Llit_19:
  .quad 10
  .ascii "max-errors"
.Llit_20:
  .quad 4
  .ascii "lang"
.Llit_21:
  .quad 13
  .ascii "deny-warnings"
.Llit_22:
  .quad 8
  .ascii "registry"
.Llit_23:
  .quad 5
  .ascii "index"
.Llit_24:
  .quad 4
  .ascii "path"
.Llit_25:
  .quad 3
  .ascii "git"
.Llit_26:
  .quad 3
  .ascii "rev"
.Llit_27:
  .quad 3
  .ascii "url"
.Llit_28:
  .quad 4
  .ascii "hash"
.Llit_29:
  .quad 8
  .ascii "identity"
.Llit_30:
  .quad 15
  .ascii "manifest field "
.Llit_31:
  .quad 27
  .ascii " is not in the schema table"
.Llit_32:
  .quad 16
  .ascii "app-dependencies"
.Llit_33:
  .quad 17
  .ascii "test-dependencies"
.Llit_34:
  .quad 22
  .ascii "dependency source key "
.Llit_35:
  .quad 7
  .ascii "sha256:"
.Llit_36:
  .quad 5
  .ascii "short"
.Llit_37:
  .quad 5
  .ascii "human"
.Llit_38:
  .quad 4
  .ascii "json"
.Llit_39:
  .quad 5
  .ascii "sarif"
.Llit_40:
  .quad 1
  .ascii "/"
.Llit_41:
  .quad 1
  .ascii "."
.Llit_42:
  .quad 2
  .ascii "en"
.Llit_43:
  .quad 2
  .ascii "zh"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depSourceOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depSourceOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depHashOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depHashOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depIdentityOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depIdentityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depSourceText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depSourceText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L5
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L5:
  cmp rbx, 1
  jne .L7
  .L5x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-72]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L8
  .L7:
  test rbx, rbx
  jne .L9
  .L7x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L9:
  call rt_trap_impossible
  .L10:
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L12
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L14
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
  jmp .L15
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L11
  .L15:
  jmp .L13
  .L12:
  cmp qword ptr [rbp-40], 0
  jne .L16
  .L12x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L17
  .L16:
  call rt_trap_impossible
  .L17:
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_emptyDepAcc
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_emptyDepAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-24]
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
  mov rax, [rbp-32]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L19:
  mov rax, rdi
  cmp rax, 48
  jl .L20
  xor rax, rax
  cmp rdi, 57
  setle al
  jmp .L21
  .L20:
  mov rax, 0
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isUpperAlphaChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isUpperAlphaChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L22:
  mov rax, rdi
  cmp rax, 65
  jl .L23
  xor rax, rax
  cmp rdi, 90
  setle al
  jmp .L24
  .L23:
  mov rax, 0
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLowerAlphaChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLowerAlphaChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L25:
  mov rax, rdi
  cmp rax, 97
  jl .L26
  xor rax, rax
  cmp rdi, 122
  setle al
  jmp .L27
  .L26:
  mov rax, 0
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L28:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L29
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L31
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  call vuna_Base_x46_Class_x46_Eq_x46__x61__x61_
  test rax, rax
  je .L33
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  jmp .L28
  .L33:
  mov rax, 0
  .L34:
  jmp .L32
  .L31:
  mov rax, 0
  .L32:
  jmp .L30
  .L29:
  cmp qword ptr [rbp-48], 0
  jne .L35
  .L29x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L37
  mov rax, 1
  jmp .L38
  .L37:
  mov rax, 0
  .L38:
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L30:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupFieldIn
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupFieldIn:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L39:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L40
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L42
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_eq
  jmp .L43
  .L42:
  mov rax, 0
  .L43:
  test rax, rax
  je .L44
  .L43x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  jmp .L45
  .L44:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L39
  .L45:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-48], 0
  jne .L46
  .L40x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L48:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_lookupEntryLine
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L49
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  jmp .L50
  .L49:
  cmp qword ptr [rbp-56], 0
  jne .L51
  .L49x:
  mov rax, 1
  jmp .L52
  .L51:
  call rt_trap_impossible
  .L52:
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringField:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L53:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_lookupEntry
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L54
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L56
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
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
  jmp .L57
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-168]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L57:
  jmp .L55
  .L54:
  cmp qword ptr [rbp-64], 0
  jne .L58
  .L54x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L59
  .L58:
  call rt_trap_impossible
  .L59:
  .L55:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringListField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringListField:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L60:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_lookupEntry
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L61
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 3
  jne .L63
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_arrayStrings
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L65
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-152]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L65:
  cmp qword ptr [rbp-112], 1
  jne .L67
  .L65x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L68
  .L67:
  call rt_trap_impossible
  .L68:
  .L66:
  jmp .L64
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-240]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L64:
  jmp .L62
  .L61:
  cmp qword ptr [rbp-64], 0
  jne .L69
  .L61x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L70
  .L69:
  call rt_trap_impossible
  .L70:
  .L62:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawIntField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawIntField:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L71:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_lookupEntry
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L72
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L74
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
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
  jmp .L75
  .L74:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-168]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L75:
  jmp .L73
  .L72:
  cmp qword ptr [rbp-64], 0
  jne .L76
  .L72x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L76:
  call rt_trap_impossible
  .L77:
  .L73:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawBoolField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawBoolField:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L78:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_lookupEntry
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L79
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 2
  jne .L81
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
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
  jmp .L82
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fieldLine
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-168]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-64], 0
  jne .L83
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L86
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
  jmp .L87
  .L86:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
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
  jmp .L90
  .L89:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L92
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
  jmp .L93
  .L92:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L93:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L94:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L95
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
  jmp .L96
  .L95:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L96:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_orEmptyList
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_orEmptyList:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L97:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L98
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L99
  .L98:
  cmp qword ptr [rbp-32], 0
  jne .L100
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L99:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_preludeEnabled
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_preludeEnabled:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L102:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L103
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L104
  .L103:
  cmp qword ptr [rbp-32], 0
  jne .L105
  .L103x:
  mov rax, 1
  jmp .L106
  .L105:
  call rt_trap_impossible
  .L106:
  .L104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLayersSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLayersSection:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L107:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L108
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L110
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L112
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L113
  .L112:
  mov rax, 0
  .L113:
  jmp .L111
  .L110:
  mov rax, 0
  .L111:
  jmp .L109
  .L108:
  mov rax, 0
  .L109:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerSeen
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerSeen:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L114:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L115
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
  je .L117
  mov rax, 1
  jmp .L118
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L114
  .L118:
  jmp .L116
  .L115:
  cmp qword ptr [rbp-40], 0
  jne .L119
  .L115x:
  mov rax, 0
  jmp .L120
  .L119:
  call rt_trap_impossible
  .L120:
  .L116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers_lam134
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers_lam134:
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L121:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L122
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
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-128], rax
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
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L124
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerSeen
  test rax, rax
  je .L126
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L121
  .L126:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 3
  jne .L128
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_arrayStrings
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L130
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L130:
  cmp qword ptr [rbp-200], 1
  jne .L132
  .L130x:
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers
  mov qword ptr [rbp-312], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers_lam134]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L132:
  call rt_trap_impossible
  .L133:
  .L131:
  jmp .L129
  .L128:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L129:
  .L127:
  jmp .L125
  .L124:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L121
  .L125:
  jmp .L123
  .L122:
  cmp qword ptr [rbp-48], 0
  jne .L135
  .L122x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L136
  .L135:
  call rt_trap_impossible
  .L136:
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L137:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L140
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  jmp .L141
  .L140:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L137
  .L141:
  jmp .L139
  .L138:
  cmp qword ptr [rbp-40], 0
  jne .L142
  .L138x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L143
  .L142:
  call rt_trap_impossible
  .L143:
  .L139:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_reachesFrom
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_reachesFrom:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L144:
  test rbx, rbx
  jg .L145
  .L144x:
  mov rax, 0
  jmp .L146
  .L145:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Container_x46_Queue_x46_pop
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L147
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-48]
  call rt_str_eq
  test rax, rax
  je .L149
  mov rax, 1
  jmp .L150
  .L149:
  mov rdi, [rbp-96]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerSeen
  test rax, rax
  je .L151
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L144
  .L151:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_pushAll
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L144
  .L150:
  jmp .L148
  .L147:
  cmp qword ptr [rbp-72], 0
  jne .L153
  .L147x:
  mov rax, 0
  jmp .L154
  .L153:
  call rt_trap_impossible
  .L154:
  .L148:
  .L146:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesTotal
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesTotal:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L155:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L156
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesTotal
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L156:
  cmp qword ptr [rbp-32], 0
  jne .L158
  .L156x:
  mov rax, 0
  jmp .L159
  .L158:
  call rt_trap_impossible
  .L159:
  .L157:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerVisitBound
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerVisitBound:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L160:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesTotal
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerHasCycle
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerHasCycle:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L161:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerVisitBound
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesOf
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_fromList
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-80]
  mov rcx, [rbp-96]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_reachesFrom
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L162:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L163
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L165
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L167
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L167:
  mov rax, 0
  .L168:
  jmp .L166
  .L165:
  mov rax, 0
  .L166:
  jmp .L164
  .L163:
  mov rax, 0
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSection:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor_2]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L169
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L169:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L170:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLintSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLintSection:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L171:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L172
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  jmp .L173
  .L172:
  mov rax, 0
  .L173:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isTestSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isTestSection:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L174:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L175
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  jmp .L176
  .L175:
  mov rax, 0
  .L176:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L178
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L180
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L182
  mov rax, [rbp-72]
  jmp .L183
  .L182:
  lea rax, [rip + .Llit_8]
  .L183:
  jmp .L181
  .L180:
  lea rax, [rip + .Llit_8]
  .L181:
  jmp .L179
  .L178:
  lea rax, [rip + .Llit_8]
  .L179:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionHasField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionHasField:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L184:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L185
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L187
  mov rax, 1
  jmp .L188
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L184
  .L188:
  jmp .L186
  .L185:
  cmp qword ptr [rbp-40], 0
  jne .L189
  .L185x:
  mov rax, 0
  jmp .L190
  .L189:
  call rt_trap_impossible
  .L190:
  .L186:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_hasAcc
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_hasAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L191:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L192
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L194
  mov rax, 1
  jmp .L195
  .L194:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L191
  .L195:
  jmp .L193
  .L192:
  cmp qword ptr [rbp-40], 0
  jne .L196
  .L192x:
  mov rax, 0
  jmp .L197
  .L196:
  call rt_trap_impossible
  .L197:
  .L193:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_ensureAcc
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_ensureAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L198:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_hasAcc
  test rax, rax
  je .L199
  mov rax, [rbp-32]
  jmp .L200
  .L199:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_emptyDepAcc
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
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L200:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_mapAcc
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_mapAcc:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L201:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call rt_str_eq
  test rax, rax
  je .L204
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L206
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r11, [rdi]
  call r11
  jmp .L207
  .L206:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L207:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L205
  .L204:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_mapAcc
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
  .L205:
  jmp .L203
  .L202:
  cmp qword ptr [rbp-48], 0
  jne .L208
  .L202x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccPath
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccPath:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L210:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccGit
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccGit:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L211:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccRev
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccRev:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L212:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccUrl
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccUrl:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L213:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccHash
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccHash:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L214:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccIdentity
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccIdentity:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L215:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccPath
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccPath:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccPath
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccGit
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccGit:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccGit
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccRev
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccRev:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccRev
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccUrl
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccUrl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccUrl
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccHash
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccHash:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccHash
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccIdentity
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccIdentity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccIdentity
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema:
  push rbp
  mov rbp, rsp
  sub rsp, 1296
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  lea rax, [rip + .Llit_14]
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
  mov qword ptr [rbp-288], rdx
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-336], rax
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-416], rax
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-456], rax
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-536], rax
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  lea rax, [rip + .Llit_16]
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
  mov qword ptr [rbp-608], rdx
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-616], rax
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-656], rax
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-696], rax
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-728], rdx
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-736], rax
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-768], rdx
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-776], rax
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-824], rdx
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-992], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccPath_2]
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccGit_2]
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1024]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1048], rdx
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccRev_2]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1080], rdx
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-1088], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccUrl_2]
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1112], rdx
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-1120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccHash_2]
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1144], rdx
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_setAccIdentity_2]
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam222
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam222:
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
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam221
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam221:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam222_1]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam226
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam226:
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam225
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam225:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam226_1]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam230
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam230:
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
  mov qword ptr [rdx], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam229
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam229:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam230_1]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam234
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam234:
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
  mov qword ptr [rdx], 3
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam233
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam233:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam234_1]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L216:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupFieldIn
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L217
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L219
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringField
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam221_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L219:
  cmp rbx, 1
  jne .L223
  .L219x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringListField
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam225_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L223:
  cmp rbx, 2
  jne .L227
  .L223x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawIntField
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam229_1]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L227:
  cmp rbx, 3
  jne .L231
  .L227x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawBoolField
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam233_1]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L231:
  call rt_trap_impossible
  .L232:
  .L228:
  .L224:
  .L220:
  jmp .L218
  .L217:
  cmp qword ptr [rbp-88], 0
  jne .L235
  .L217x:
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_31]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L235:
  call rt_trap_impossible
  .L236:
  .L218:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField_lam238
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField_lam238:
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
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L237:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField_lam238_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField_lam240
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField_lam240:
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
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L239:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField_lam240_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField_lam242
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField_lam242:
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
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L241:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField_lam242_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField_lam244
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField_lam244:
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
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L243:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField_lam244_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_schemaSectionKnown
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_schemaSectionKnown:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L245:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionHasField
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkOneEntry
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkOneEntry:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1312
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L246:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rbx, [rdx+24]
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L247
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, rbx
  mov rdx, [rbp-136]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L247:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L249
  mov rax, [rbp-56]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 3
  jne .L251
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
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
  jmp .L252
  .L251:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-256], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, rbx
  mov rdx, [rbp-280]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L252:
  jmp .L250
  .L249:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLayersSection
  test rax, rax
  je .L253
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-304], rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-440], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-296]
  mov rsi, rbx
  mov rdx, [rbp-384]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L253:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
  test rax, rax
  je .L255
  mov rax, [rbp-48]
  mov qword ptr [rbp-472], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L257
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L258
  .L257:
  cmp qword ptr [rbp-504], 0
  jne .L259
  .L257x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-536], rax
  mov qword ptr [rbp-544], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-536]
  mov rsi, rbx
  mov rdx, [rbp-576]
  mov rcx, [rbp-584]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt2
  .L259:
  call rt_trap_impossible
  .L260:
  .L258:
  jmp .L256
  .L255:
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
  test rax, rax
  je .L261
  mov rax, [rbp-48]
  mov qword ptr [rbp-616], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 1
  jne .L263
  mov rdx, [rbp-640]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L264
  .L263:
  cmp qword ptr [rbp-648], 0
  jne .L265
  .L263x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-680], rax
  mov qword ptr [rbp-688], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-696]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-720], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-680]
  mov rsi, rbx
  mov rdx, [rbp-720]
  mov rcx, [rbp-728]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt2
  .L265:
  call rt_trap_impossible
  .L266:
  .L264:
  jmp .L262
  .L261:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSection]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-752], rax
  mov rsi, rax
  mov rdi, [rbp-744]
  mov r11, [rdi]
  call r11
  test rax, rax
  je .L267
  mov rax, [rbp-48]
  mov qword ptr [rbp-760], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L269
  mov rdx, [rbp-784]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L270
  .L269:
  cmp qword ptr [rbp-792], 0
  jne .L271
  .L269x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-824], rax
  mov qword ptr [rbp-832], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-840]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-864], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-824]
  mov rsi, rbx
  mov rdx, [rbp-864]
  mov rcx, [rbp-872]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt2
  .L271:
  call rt_trap_impossible
  .L272:
  .L270:
  jmp .L268
  .L267:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-896], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-904], rax
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-896]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L273
  mov rax, 0
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-944]
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L274
  .L273:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-968], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-976], rax
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-960]
  mov rsi, [rbp-968]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L275
  mov rax, 0
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L276
  .L275:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-1048], rax
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1032]
  mov rsi, [rbp-1040]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L277
  mov rax, 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L278
  .L277:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLintSection
  test rax, rax
  je .L279
  mov rax, 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L280
  .L279:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isTestSection
  test rax, rax
  je .L281
  mov rax, 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L282
  .L281:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_schemaSectionKnown
  test rax, rax
  je .L283
  mov rax, [rbp-40]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1136]
  mov rsi, [rbp-1144]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupFieldIn
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1176], rax
  cmp qword ptr [rbp-1176], 1
  jne .L285
  mov rdx, [rbp-1168]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L286
  .L285:
  cmp qword ptr [rbp-1176], 0
  jne .L287
  .L285x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1208], rax
  mov qword ptr [rbp-1216], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, [rbp-1224]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1248], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1208]
  mov rsi, rbx
  mov rdx, [rbp-1248]
  mov rcx, [rbp-1256]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt2
  .L287:
  call rt_trap_impossible
  .L288:
  .L286:
  jmp .L284
  .L283:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1272], rax
  mov qword ptr [rbp-1280], rbx
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1304], rdx
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_joinDots
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1272]
  mov rsi, rbx
  mov rdx, [rbp-1304]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L284:
  .L282:
  .L280:
  .L278:
  .L276:
  .L274:
  .L268:
  .L262:
  .L256:
  .L254:
  .L250:
  .L248:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkEntries
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkEntries:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L289:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L290
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkOneEntry
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L292
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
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
  jmp .L293
  .L292:
  cmp qword ptr [rbp-72], 0
  jne .L294
  .L292x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L289
  .L294:
  call rt_trap_impossible
  .L295:
  .L293:
  jmp .L291
  .L290:
  cmp qword ptr [rbp-40], 0
  jne .L296
  .L290x:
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
  jmp .L297
  .L296:
  call rt_trap_impossible
  .L297:
  .L291:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringValueOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringValueOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L298:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L299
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
  jmp .L300
  .L299:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-120]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L300:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry_lam304
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry_lam304:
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
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L305
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L306
  .L305:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L306:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_mapAcc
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry:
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
  .L301:
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_ensureAcc
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L302
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringValueOf
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry_lam304]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L302:
  cmp qword ptr [rbp-104], 0
  jne .L307
  .L302x:
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-144], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_31]
  mov rsi, rax
  mov rdi, [rbp-144]
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L307:
  call rt_trap_impossible
  .L308:
  .L303:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTables
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTables:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L309:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L310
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
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
  test rax, rax
  je .L312
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  mov r8, [rbp-152]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L314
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
  jmp .L315
  .L314:
  cmp qword ptr [rbp-176], 0
  jne .L316
  .L314x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-40], rax
  jmp .L309
  .L316:
  call rt_trap_impossible
  .L317:
  .L315:
  jmp .L313
  .L312:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L309
  .L313:
  jmp .L311
  .L310:
  cmp qword ptr [rbp-56], 0
  jne .L318
  .L310x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  jmp .L319
  .L318:
  call rt_trap_impossible
  .L319:
  .L311:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectStrings
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectStrings:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L320:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L321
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
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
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
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L323
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L325
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  jmp .L320
  .L325:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L323:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L320
  .L324:
  jmp .L322
  .L321:
  cmp qword ptr [rbp-56], 0
  jne .L327
  .L321x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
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
  jmp .L328
  .L327:
  call rt_trap_impossible
  .L328:
  .L322:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_pathSource
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_pathSource:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L330
  lea rax, [rip + .Llit_8]
  jmp .L331
  .L330:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_normalizePath
  .L331:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildDependency
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildDependency:
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L332:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L333
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L335
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, [rbp-144]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L335:
  cmp qword ptr [rbp-80], 0
  jne .L337
  .L335x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L339
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-216]
  mov rdx, [rbp-248]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L339:
  cmp qword ptr [rbp-184], 0
  jne .L341
  .L339x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_pathSource
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L342
  .L341:
  call rt_trap_impossible
  .L342:
  .L340:
  jmp .L338
  .L337:
  call rt_trap_impossible
  .L338:
  .L336:
  jmp .L334
  .L333:
  cmp qword ptr [rbp-48], 0
  jne .L343
  .L333x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L345
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L347
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-424]
  mov rdx, [rbp-456]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L347:
  cmp qword ptr [rbp-400], 1
  jne .L349
  .L347x:
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L351
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-536]
  mov rdx, [rbp-568]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L351:
  cmp qword ptr [rbp-504], 0
  jne .L353
  .L351x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-480]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-664], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L354
  .L353:
  call rt_trap_impossible
  .L354:
  .L352:
  jmp .L350
  .L349:
  call rt_trap_impossible
  .L350:
  .L348:
  jmp .L346
  .L345:
  cmp qword ptr [rbp-368], 0
  jne .L355
  .L345x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 1
  jne .L357
  mov rdx, [rbp-704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-760], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L358
  .L357:
  cmp qword ptr [rbp-712], 0
  jne .L359
  .L357x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-840]
  mov rdx, [rbp-872]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L359:
  call rt_trap_impossible
  .L360:
  .L358:
  jmp .L356
  .L355:
  call rt_trap_impossible
  .L356:
  .L346:
  jmp .L344
  .L343:
  call rt_trap_impossible
  .L344:
  .L334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildTables
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildTables:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L361:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L362
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildDependency
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L364
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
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
  jmp .L365
  .L364:
  cmp qword ptr [rbp-80], 0
  jne .L366
  .L364x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  jmp .L361
  .L366:
  call rt_trap_impossible
  .L367:
  .L365:
  jmp .L363
  .L362:
  cmp qword ptr [rbp-48], 0
  jne .L368
  .L362x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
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
  jmp .L369
  .L368:
  call rt_trap_impossible
  .L369:
  .L363:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depOfString
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depOfString:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L370:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_pathSource
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depOfString
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depOfString:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depOfString
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L371:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectStrings
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L372
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L373
  .L372:
  cmp qword ptr [rbp-88], 0
  jne .L374
  .L372x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTables
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L376
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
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
  jmp .L377
  .L376:
  cmp qword ptr [rbp-176], 0
  jne .L378
  .L376x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildTables
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L380
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L381
  .L380:
  cmp qword ptr [rbp-256], 0
  jne .L382
  .L380x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depOfString_1]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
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
  jmp .L383
  .L382:
  call rt_trap_impossible
  .L383:
  .L381:
  jmp .L379
  .L378:
  call rt_trap_impossible
  .L379:
  .L377:
  jmp .L375
  .L374:
  call rt_trap_impossible
  .L375:
  .L373:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependencies
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependencies:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L384:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectAppDependencies
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectAppDependencies:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L385:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTestDependencies
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTestDependencies:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L386:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isHexChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isHexChar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L387:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
  test rax, rax
  je .L388
  mov rax, 1
  jmp .L389x
  .L388:
  cmp rbx, 65
  jl .L390
  .L388x:
  xor rax, rax
  cmp rbx, 70
  setle al
  jmp .L391
  .L390:
  mov rax, 0
  .L391:
  .L389:
  test rax, rax
  je .L392
  .L389x:
  mov rax, 1
  jmp .L393
  .L392:
  cmp rbx, 97
  jl .L394
  .L392x:
  xor rax, rax
  cmp rbx, 102
  setle al
  jmp .L395
  .L394:
  mov rax, 0
  .L395:
  .L393:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L396:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L397
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isHexChar
  test rax, rax
  je .L399
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L396
  .L399:
  mov rax, 0
  .L400:
  jmp .L398
  .L397:
  cmp qword ptr [rbp-32], 0
  jne .L401
  .L397x:
  mov rax, 1
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L398:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validHashText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validHashText:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L403:
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L404
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rax, 71
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L406
  mov rdi, 7
  mov rsi, 64
  mov rdx, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_substring
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strUnpack
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex
  .L406:
  mov rax, 0
  .L407:
  jmp .L405
  .L404:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-72], rax
  mov rax, 64
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L408
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex
  .L408:
  mov rax, 0
  .L409:
  .L405:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L410:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L411
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validHashText
  test rax, rax
  je .L413
  mov rax, 0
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
  jmp .L414
  .L413:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L414:
  jmp .L412
  .L411:
  cmp qword ptr [rbp-48], 0
  jne .L415
  .L411x:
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
  jmp .L416
  .L415:
  call rt_trap_impossible
  .L416:
  .L412:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkIdentityForm
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkIdentityForm:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L417:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L418
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validHashText
  test rax, rax
  je .L420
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
  jmp .L421
  .L420:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L421:
  jmp .L419
  .L418:
  cmp qword ptr [rbp-40], 0
  jne .L422
  .L418x:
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
  jmp .L423
  .L422:
  call rt_trap_impossible
  .L423:
  .L419:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependency
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependency:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L424:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L425
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
  .L425:
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkIdentityForm
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L427
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L428
  .L427:
  cmp qword ptr [rbp-120], 0
  jne .L429
  .L427x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L431
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L433
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L433:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
  .L431:
  cmp rbx, 1
  jne .L435
  .L431x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L437
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-296]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L437:
  cmp qword ptr [rbp-264], 1
  jne .L439
  .L437x:
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rax, [rbp-240]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L441
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-360]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L441:
  mov rax, [rbp-248]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L443
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-416]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L443:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
  .L439:
  call rt_trap_impossible
  .L440:
  .L438:
  jmp .L436
  .L435:
  cmp rbx, 2
  jne .L445
  .L435x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L447
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-480], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-480]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L447:
  cmp qword ptr [rbp-448], 1
  jne .L449
  .L447x:
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov rax, [rbp-432]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L451
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-544]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L451:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
  .L449:
  call rt_trap_impossible
  .L450:
  .L448:
  jmp .L446
  .L445:
  call rt_trap_impossible
  .L446:
  .L436:
  .L432:
  jmp .L430
  .L429:
  call rt_trap_impossible
  .L430:
  .L428:
  .L426:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDepsSeen
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDepsSeen:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L453:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L454
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L456
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L456:
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependency
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L458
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
  jmp .L459
  .L458:
  cmp qword ptr [rbp-136], 0
  jne .L460
  .L458x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L453
  .L460:
  call rt_trap_impossible
  .L461:
  .L459:
  .L457:
  jmp .L455
  .L454:
  cmp qword ptr [rbp-48], 0
  jne .L462
  .L454x:
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L463
  .L462:
  call rt_trap_impossible
  .L463:
  .L455:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependencies
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependencies:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L464:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDepsSeen
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagFormat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagFormat:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L465:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L466
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L468
  mov rax, 1
  jmp .L469x
  .L468:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L469:
  test rax, rax
  je .L470
  .L469x:
  mov rax, 1
  jmp .L471x
  .L470:
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L471:
  test rax, rax
  je .L472
  .L471x:
  mov rax, 1
  jmp .L473x
  .L472:
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L473:
  test rax, rax
  je .L474
  .L473x:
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
  jmp .L475
  .L474:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L475:
  jmp .L467
  .L466:
  cmp qword ptr [rbp-40], 0
  jne .L476
  .L466x:
  mov rax, 0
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
  jmp .L477
  .L476:
  call rt_trap_impossible
  .L477:
  .L467:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagMax
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagMax:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L478:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L479
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  cmp rax, 1
  jl .L481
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
  jmp .L482
  .L481:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L482:
  jmp .L480
  .L479:
  cmp qword ptr [rbp-40], 0
  jne .L483
  .L479x:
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
  jmp .L484
  .L483:
  call rt_trap_impossible
  .L484:
  .L480:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_startsWithSection
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_startsWithSection:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L485:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L486
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L486:
  cmp qword ptr [rbp-40], 0
  jne .L488
  .L486x:
  mov rax, 0
  jmp .L489
  .L488:
  call rt_trap_impossible
  .L489:
  .L487:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L490:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L491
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_startsWithSection
  test rax, rax
  je .L493
  mov rax, 1
  jmp .L494
  .L493:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L490
  .L494:
  jmp .L492
  .L491:
  cmp qword ptr [rbp-40], 0
  jne .L495
  .L491x:
  mov rax, 0
  jmp .L496
  .L495:
  call rt_trap_impossible
  .L496:
  .L492:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkRootSections
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkRootSections:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L497:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L498
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent
  test rax, rax
  je .L500
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L500:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L497
  .L498:
  cmp qword ptr [rbp-48], 0
  jne .L502
  .L498x:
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
  jmp .L503
  .L502:
  call rt_trap_impossible
  .L503:
  .L499:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateRootShape
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateRootShape:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L504:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L505
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L507
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
  .L507:
  mov rdi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  call vuna_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_a
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Class_x46_Eq_x46__x61__x61_
  test rax, rax
  je .L509
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
  .L509:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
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
  mov rax, [rbp-216]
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
  mov rax, [rbp-208]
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
  mov rax, [rbp-200]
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
  mov rax, [rbp-192]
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
  mov rax, [rbp-184]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkRootSections
  .L505:
  cmp qword ptr [rbp-56], 1
  jne .L511
  .L505x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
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
  jmp .L512
  .L511:
  call rt_trap_impossible
  .L512:
  .L506:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageChars
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageChars:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L513:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L514
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLowerAlphaChar
  test rax, rax
  je .L516
  mov rax, 1
  jmp .L517x
  .L516:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
  .L517:
  test rax, rax
  je .L518
  .L517x:
  mov rax, 1
  jmp .L519x
  .L518:
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 45
  sete al
  .L519:
  test rax, rax
  je .L520
  .L519x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L513
  .L520:
  mov rax, 0
  .L521:
  jmp .L515
  .L514:
  cmp qword ptr [rbp-32], 0
  jne .L522
  .L514x:
  mov rax, 1
  jmp .L523
  .L522:
  call rt_trap_impossible
  .L523:
  .L515:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L524:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageChars
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleTail
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleTail:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L525:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L526
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isUpperAlphaChar
  test rax, rax
  je .L528
  mov rax, 1
  jmp .L529x
  .L528:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLowerAlphaChar
  .L529:
  test rax, rax
  je .L530
  .L529x:
  mov rax, 1
  jmp .L531x
  .L530:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
  .L531:
  test rax, rax
  je .L532
  .L531x:
  mov rax, 1
  jmp .L533x
  .L532:
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 95
  sete al
  .L533:
  test rax, rax
  je .L534
  .L533x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L525
  .L534:
  mov rax, 0
  .L535:
  jmp .L527
  .L526:
  cmp qword ptr [rbp-32], 0
  jne .L536
  .L526x:
  mov rax, 1
  jmp .L537
  .L536:
  call rt_trap_impossible
  .L537:
  .L527:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegmentChars
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegmentChars:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L538:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L539
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isUpperAlphaChar
  test rax, rax
  je .L541
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleTail
  .L541:
  mov rax, 0
  .L542:
  jmp .L540
  .L539:
  cmp qword ptr [rbp-32], 0
  jne .L543
  .L539x:
  mov rax, 0
  jmp .L544
  .L543:
  call rt_trap_impossible
  .L544:
  .L540:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegment
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegment:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L545:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegmentChars
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegments
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegments:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L546:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L547
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegment
  test rax, rax
  je .L549
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L546
  .L549:
  mov rax, 0
  .L550:
  jmp .L548
  .L547:
  cmp qword ptr [rbp-32], 0
  jne .L551
  .L547x:
  mov rax, 1
  jmp .L552
  .L551:
  call rt_trap_impossible
  .L552:
  .L548:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L553:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_splitOnDot
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleSegments
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayerTargets
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayerTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L554:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L555
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleName
  test rax, rax
  je .L557
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L554
  .L557:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L555:
  cmp qword ptr [rbp-40], 0
  jne .L559
  .L555x:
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
  jmp .L560
  .L559:
  call rt_trap_impossible
  .L560:
  .L556:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayers
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayers:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L561:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L562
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
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleName
  test rax, rax
  je .L564
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayerTargets
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L566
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
  jmp .L567
  .L566:
  cmp qword ptr [rbp-120], 0
  jne .L568
  .L566x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerHasCycle
  test rax, rax
  je .L570
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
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
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L570:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L561
  .L568:
  call rt_trap_impossible
  .L569:
  .L567:
  jmp .L565
  .L564:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rbp-288], 0
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
  .L565:
  jmp .L563
  .L562:
  cmp qword ptr [rbp-48], 0
  jne .L572
  .L562x:
  mov rax, 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L573
  .L572:
  call rt_trap_impossible
  .L573:
  .L563:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateName:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L574:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L575
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L577
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
  .L577:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageName
  test rax, rax
  je .L579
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
  jmp .L580
  .L579:
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-152]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L580:
  .L578:
  jmp .L576
  .L575:
  cmp qword ptr [rbp-56], 0
  jne .L581
  .L575x:
  mov rax, [rbp-16]
  test rax, rax
  je .L583
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_gt_int
  jmp .L584
  .L583:
  mov rax, 0
  .L584:
  test rax, rax
  je .L585
  .L584x:
  mov rax, 0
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
  jmp .L586
  .L585:
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
  .L586:
  jmp .L582
  .L581:
  call rt_trap_impossible
  .L582:
  .L576:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateMembers
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateMembers:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L587:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L588
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L590
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
  .L590:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L587
  .L588:
  cmp qword ptr [rbp-40], 0
  jne .L592
  .L588x:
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
  jmp .L593
  .L592:
  call rt_trap_impossible
  .L593:
  .L589:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateModules
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateModules:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L594:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L595
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleName
  test rax, rax
  je .L597
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L594
  .L597:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L595:
  cmp qword ptr [rbp-40], 0
  jne .L599
  .L595x:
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
  jmp .L600
  .L599:
  call rt_trap_impossible
  .L600:
  .L596:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateExports
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateExports:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L601:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L602
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateModules
  .L602:
  cmp qword ptr [rbp-40], 0
  jne .L604
  .L602x:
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
  jmp .L605
  .L604:
  call rt_trap_impossible
  .L605:
  .L603:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam611
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam611:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Applicative_83f629f6859439d4_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-280], rax
  mov rdi, 128
  call rt_alloc_fast
  mov qword ptr [rax+128], 0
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
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+120], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Applicative_x46_pure
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam610
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam610:
  push rbp
  mov rbp, rsp
  sub rsp, 176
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-136]
  mov rdx, rsi
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayers
  mov qword ptr [rbp-160], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam611]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam609
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam609:
  push rbp
  mov rbp, rsp
  sub rsp, 192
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependencies
  mov qword ptr [rbp-176], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam610]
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
  mov rax, [rbp-72]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-176]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam608
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam608:
  push rbp
  mov rbp, rsp
  sub rsp, 176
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateExports
  mov qword ptr [rbp-160], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam609]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam607
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam607:
  push rbp
  mov rbp, rsp
  sub rsp, 176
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateMembers
  mov qword ptr [rbp-160], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam608]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L606:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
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
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-40]
  mov rdx, [rbp-96]
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateName
  mov qword ptr [rbp-168], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam607]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirResult
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirResult:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L612:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L613
  lea rax, [rip + .Llit_40]
  jmp .L614
  .L613:
  mov rax, [rbp-16]
  .L614:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirFromRev
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirFromRev:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L615:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L616
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 47
  jne .L618
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call rt_strPack
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirResult
  .L618:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L615
  .L616:
  cmp qword ptr [rbp-32], 0
  jne .L620
  .L616x:
  lea rax, [rip + .Llit_41]
  jmp .L621
  .L620:
  call rt_trap_impossible
  .L621:
  .L617:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestDir
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestDir:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L622:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirFromRev
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagLang
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagLang:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L623:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L624
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L626
  mov rax, 1
  jmp .L627x
  .L626:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L627:
  test rax, rax
  je .L628
  .L627x:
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
  jmp .L629
  .L628:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
  .L629:
  jmp .L625
  .L624:
  cmp qword ptr [rbp-40], 0
  jne .L630
  .L624x:
  mov rax, 0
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
  jmp .L631
  .L630:
  call rt_trap_impossible
  .L631:
  .L625:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam651
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam651:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Applicative_83f629f6859439d4_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_orEmptyList
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_preludeEnabled
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  mov rdi, 128
  call rt_alloc_fast
  mov qword ptr [rax+128], 0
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
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+120], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Applicative_x46_pure
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam650
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam650:
  push rbp
  mov rbp, rsp
  sub rsp, 176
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagLang
  mov qword ptr [rbp-160], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam651]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam649
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam649:
  push rbp
  mov rbp, rsp
  sub rsp, 176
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
  mov rax, [rdi+136]
  mov qword ptr [rbp-136], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagMax
  mov qword ptr [rbp-160], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam650]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam648
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam648:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagFormat
  mov qword ptr [rbp-152], rax
  mov rdi, 144
  call rt_alloc_fast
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam649]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+136], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam647
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam647:
  push rbp
  mov rbp, rsp
  sub rsp, 224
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
  mov rax, [rdi+104]
  mov qword ptr [rbp-104], rax
  mov rax, [rdi+112]
  mov qword ptr [rbp-112], rax
  mov rax, [rdi+120]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-208], rax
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
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam648]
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
  mov rax, [rbp-40]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-208]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam646
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam646:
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
  mov qword ptr [rbp-120], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
  mov qword ptr [rbp-200], rax
  mov rdi, 128
  call rt_alloc_fast
  mov qword ptr [rax+128], 0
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam647]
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
  mov rax, [rbp-72]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+120], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-200]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam645
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam645:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-192], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam646]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+112], rax
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-192]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam644
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam644:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField
  mov qword ptr [rbp-184], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam645]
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
  mov rax, [rbp-48]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-184]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam643
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam643:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], rax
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
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
  mov qword ptr [rbp-176], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam644]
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
  mov rax, [rbp-72]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+96], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-176]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam642
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam642:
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
  mov qword ptr [rbp-88], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-168], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam643]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-168]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam641
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam641:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTestDependencies
  mov qword ptr [rbp-96], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam642]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam640
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam640:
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
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectAppDependencies
  mov qword ptr [rbp-88], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam641]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam639
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam639:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependencies
  mov qword ptr [rbp-80], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam640]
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
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam638
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam638:
  push rbp
  mov rbp, rsp
  sub rsp, 160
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam639]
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
  mov rdi, [rbp-72]
  mov rsi, [rbp-144]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam637
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam637:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_orEmptyList
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateRootShape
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam638]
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
  mov rdi, [rbp-64]
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam636
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam636:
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
  mov qword ptr [rbp-48], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_12]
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
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField
  mov qword ptr [rbp-128], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam637]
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
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-128]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam635
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam635:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam636]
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
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-120]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam634
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam634:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam635]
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
  mov rdi, [rbp-40]
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam633
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam633:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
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
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam634]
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
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L632:
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkEntries
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam633]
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
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest_lam653
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest_lam653:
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
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L652:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_parseTomlAt
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest_lam653]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.section .note.GNU-stack,"",@progbits
