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
  .quad 0
  .ascii ""
.Llit_8:
  .quad 7
  .ascii "package"
.Llit_9:
  .quad 4
  .ascii "name"
.Llit_10:
  .quad 16
  .ascii "implicit-prelude"
.Llit_11:
  .quad 9
  .ascii "workspace"
.Llit_12:
  .quad 7
  .ascii "members"
.Llit_13:
  .quad 6
  .ascii "export"
.Llit_14:
  .quad 7
  .ascii "modules"
.Llit_15:
  .quad 11
  .ascii "diagnostics"
.Llit_16:
  .quad 6
  .ascii "format"
.Llit_17:
  .quad 8
  .ascii "warnings"
.Llit_18:
  .quad 10
  .ascii "max-errors"
.Llit_19:
  .quad 4
  .ascii "lang"
.Llit_20:
  .quad 13
  .ascii "deny-warnings"
.Llit_21:
  .quad 8
  .ascii "registry"
.Llit_22:
  .quad 5
  .ascii "index"
.Llit_23:
  .quad 4
  .ascii "path"
.Llit_24:
  .quad 3
  .ascii "git"
.Llit_25:
  .quad 3
  .ascii "rev"
.Llit_26:
  .quad 3
  .ascii "url"
.Llit_27:
  .quad 4
  .ascii "hash"
.Llit_28:
  .quad 8
  .ascii "identity"
.Llit_29:
  .quad 15
  .ascii "manifest field "
.Llit_30:
  .quad 27
  .ascii " is not in the schema table"
.Llit_31:
  .quad 17
  .ascii "test-dependencies"
.Llit_32:
  .quad 22
  .ascii "dependency source key "
.Llit_33:
  .quad 7
  .ascii "sha256:"
.Llit_34:
  .quad 5
  .ascii "short"
.Llit_35:
  .quad 5
  .ascii "human"
.Llit_36:
  .quad 4
  .ascii "json"
.Llit_37:
  .quad 5
  .ascii "sarif"
.Llit_38:
  .quad 1
  .ascii "/"
.Llit_39:
  .quad 1
  .ascii "."
.Llit_40:
  .quad 2
  .ascii "en"
.Llit_41:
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L5
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L5:
  cmp qword ptr [rbp-32], 1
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
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-72]
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 0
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
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L9:
  call rt_trap_impossible
  .L10:
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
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
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L14
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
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
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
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
  mov rax, [rbp-144]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L19:
  mov rax, [rbp-16]
  cmp rax, 48
  jl .L20
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 57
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
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L22:
  mov rax, [rbp-16]
  cmp rax, 65
  jl .L23
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 90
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
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L25:
  mov rax, [rbp-16]
  cmp rax, 97
  jl .L26
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 122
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
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L42
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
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
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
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
  jmp .L57
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 10
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L57:
  jmp .L55
  .L54:
  cmp qword ptr [rbp-64], 0
  jne .L58
  .L54x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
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
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_arrayStrings
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L65
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 15
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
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
  jmp .L68
  .L67:
  call rt_trap_impossible
  .L68:
  .L66:
  jmp .L64
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 15
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-240]
  mov rcx, [rbp-248]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L64:
  jmp .L62
  .L61:
  cmp qword ptr [rbp-64], 0
  jne .L69
  .L61x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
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
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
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
  jmp .L75
  .L74:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L75:
  jmp .L73
  .L72:
  cmp qword ptr [rbp-64], 0
  jne .L76
  .L72x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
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
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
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
  jmp .L82
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-64], 0
  jne .L83
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L87
  .L86:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L90
  .L89:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L93
  .L92:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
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
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L96
  .L95:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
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
  mov rsi, [rbp-64]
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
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
  mov rdx, [rbp-72]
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-160]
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
  mov rdi, [rbp-184]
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 15
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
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
  mov rcx, [rbp-248]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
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
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-304]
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
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-328]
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
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 15
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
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
  mov rcx, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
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
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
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
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L140
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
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
  mov rdx, [rbp-88]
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
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Base_x46_Container_x46_Queue_x46_pushAll
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-40], rax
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
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesTotal
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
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
  mov rdi, [rbp-32]
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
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
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerUsesOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Container_x46_Queue_x46_fromList
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-80]
  mov rcx, [rbp-96]
  mov r8, [rbp-112]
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
  mov rsi, [rbp-64]
  call rt_str_eq
  jmp .L173
  .L172:
  mov rax, 0
  .L173:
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
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L177
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L179
  mov rax, [rbp-72]
  jmp .L180
  .L179:
  lea rax, [rip + .Llit_7]
  .L180:
  jmp .L178
  .L177:
  lea rax, [rip + .Llit_7]
  .L178:
  jmp .L176
  .L175:
  lea rax, [rip + .Llit_7]
  .L176:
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
  .L181:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L182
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
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L184
  mov rax, 1
  jmp .L185
  .L184:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L181
  .L185:
  jmp .L183
  .L182:
  cmp qword ptr [rbp-40], 0
  jne .L186
  .L182x:
  mov rax, 0
  jmp .L187
  .L186:
  call rt_trap_impossible
  .L187:
  .L183:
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
  .L188:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L189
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L191
  mov rax, 1
  jmp .L192
  .L191:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L188
  .L192:
  jmp .L190
  .L189:
  cmp qword ptr [rbp-40], 0
  jne .L193
  .L189x:
  mov rax, 0
  jmp .L194
  .L193:
  call rt_trap_impossible
  .L194:
  .L190:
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
  .L195:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_hasAcc
  test rax, rax
  je .L196
  mov rax, [rbp-32]
  jmp .L197
  .L196:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_emptyDepAcc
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L197:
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
  .L198:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L199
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
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_eq
  test rax, rax
  je .L201
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L203
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r11, [rdi]
  call r11
  jmp .L204
  .L203:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L204:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L202
  .L201:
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
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  .L202:
  jmp .L200
  .L199:
  cmp qword ptr [rbp-48], 0
  jne .L205
  .L199x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L206
  .L205:
  call rt_trap_impossible
  .L206:
  .L200:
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
  .L207:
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
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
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
  .L208:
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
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
  .L209:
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
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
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
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_8]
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
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 3
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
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
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-312], rax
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
  mov rax, [rbp-320]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-336], rax
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-368], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-392], rax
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
  mov rax, [rbp-400]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_15]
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
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-456], rax
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov qword ptr [rdx], 3
  mov rax, [rbp-464]
  mov qword ptr [rbp-472], rax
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
  mov rax, [rbp-480]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-528], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-536], rax
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 2
  mov rax, [rbp-544]
  mov qword ptr [rbp-552], rax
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
  mov rax, [rbp-560]
  mov qword ptr [rbp-568], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-576], rax
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-616], rax
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 0
  mov rax, [rbp-624]
  mov qword ptr [rbp-632], rax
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
  mov rax, [rbp-640]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-656], rax
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-688], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-696], rax
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx], 3
  mov rax, [rbp-704]
  mov qword ptr [rbp-712], rax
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
  mov rax, [rbp-720]
  mov qword ptr [rbp-728], rax
  lea rax, [rip + .Llit_21]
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
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-776], rax
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-784]
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov qword ptr [rbp-792], rax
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
  mov rax, [rbp-800]
  mov qword ptr [rbp-808], rax
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-816]
  mov qword ptr [rdx], 0
  mov rax, [rbp-816]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-848]
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-880]
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-912]
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-928]
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-944]
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-960]
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-976]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-984], rax
  lea rax, [rip + .Llit_23]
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
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1016], rax
  lea rax, [rip + .Llit_24]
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
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1048], rax
  lea rax, [rip + .Llit_25]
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
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + .Llit_26]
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
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1112], rax
  lea rax, [rip + .Llit_27]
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
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1144], rax
  lea rax, [rip + .Llit_28]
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
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1176], rax
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-1216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-1232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, [rbp-1248]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-1264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam219
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam219:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam218
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam218:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam219_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam223
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam223:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam222
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam222:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam223_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam227
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam227:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam226
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam226:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam227_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam231
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam231:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 3
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam230
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam230:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Functor_cb3149af90c98a8e_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam231_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Base_x46_Class_x46_Functor_x46_fmap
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L213:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupFieldIn
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L214
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L216
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringField
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam218_1]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L216:
  cmp qword ptr [rbp-120], 1
  jne .L220
  .L216x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawStringListField
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam222_1]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L220:
  cmp qword ptr [rbp-120], 2
  jne .L224
  .L220x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawIntField
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam226_1]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L224:
  cmp qword ptr [rbp-120], 3
  jne .L228
  .L224x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_rawBoolField
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField_lam230_1]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L228:
  call rt_trap_impossible
  .L229:
  .L225:
  .L221:
  .L217:
  jmp .L215
  .L214:
  cmp qword ptr [rbp-88], 0
  jne .L232
  .L214x:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-240]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_30]
  mov rsi, rax
  mov rdi, [rbp-192]
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L232:
  call rt_trap_impossible
  .L233:
  .L215:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField_lam235
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField_lam235:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvString_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
  .L234:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField_lam235_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField_lam237
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField_lam237:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvStringList_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
  .L236:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField_lam237_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField_lam239
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField_lam239:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvInt_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
  .L238:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField_lam239_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool
vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField_lam241
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField_lam241:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_fvBool_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Base_x46_Data_x46_Maybe_x46_maybe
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
  .L240:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_readField
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField_lam241_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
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
  .L242:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionHasField
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkOneEntry
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkOneEntry:
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L243:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L244
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 33
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L244:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_4]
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
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L246
  mov rax, [rbp-56]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 3
  jne .L248
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  jmp .L249
  .L248:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 15
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov rdx, [rbp-280]
  mov rcx, [rbp-288]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L249:
  jmp .L247
  .L246:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLayersSection
  test rax, rax
  je .L250
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-352]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 37
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-432]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, [rbp-384]
  mov rcx, [rbp-448]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L250:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSectionFor
  test rax, rax
  je .L252
  mov rax, [rbp-48]
  mov qword ptr [rbp-472], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L254
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  jmp .L255
  .L254:
  cmp qword ptr [rbp-504], 0
  jne .L256
  .L254x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-568]
  mov qword ptr [rdx], 41
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov rdx, [rbp-576]
  mov rcx, [rbp-584]
  mov r8, [rbp-592]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt2
  .L256:
  call rt_trap_impossible
  .L257:
  .L255:
  jmp .L253
  .L252:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDepTableSection]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-608], rax
  mov rsi, [rbp-608]
  mov rdi, [rbp-600]
  mov r11, [rdi]
  call r11
  test rax, rax
  je .L258
  mov rax, [rbp-48]
  mov qword ptr [rbp-616], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-632]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 1
  jne .L260
  mov rdx, [rbp-640]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  jmp .L261
  .L260:
  cmp qword ptr [rbp-648], 0
  jne .L262
  .L260x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov qword ptr [rdx], 41
  mov rax, [rbp-696]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOfSection
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov rdx, [rbp-720]
  mov rcx, [rbp-728]
  mov r8, [rbp-736]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt2
  .L262:
  call rt_trap_impossible
  .L263:
  .L261:
  jmp .L259
  .L258:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-752], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-760], rax
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx], 0
  mov rax, [rbp-768]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-784]
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-744]
  mov rsi, [rbp-752]
  mov rdx, [rbp-792]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L264
  mov rax, 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-808]
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  jmp .L265
  .L264:
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-824], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-832], rax
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-840]
  mov qword ptr [rdx], 0
  mov rax, [rbp-840]
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-856]
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov rdx, [rbp-864]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L266
  mov rax, 0
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-880]
  mov qword ptr [rdx], 0
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  jmp .L267
  .L266:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLintSection
  test rax, rax
  je .L268
  mov rax, 0
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx], 0
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  jmp .L269
  .L268:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_schemaSectionKnown
  test rax, rax
  je .L270
  mov rax, [rbp-40]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-912], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-920]
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-904]
  mov rsi, [rbp-912]
  mov rdx, [rbp-928]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupFieldIn
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 1
  jne .L272
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-968]
  mov qword ptr [rdx], 0
  mov rax, [rbp-960]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  jmp .L273
  .L272:
  cmp qword ptr [rbp-944], 0
  jne .L274
  .L272x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], 40
  mov rax, [rbp-992]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-976]
  mov rsi, [rbp-984]
  mov rdx, [rbp-1016]
  mov rcx, [rbp-1024]
  mov r8, [rbp-1032]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt2
  .L274:
  call rt_trap_impossible
  .L275:
  .L273:
  jmp .L271
  .L270:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-1064]
  mov qword ptr [rdx], 34
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_joinDots
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1048]
  mov rdx, [rbp-1072]
  mov rcx, [rbp-1080]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L271:
  .L269:
  .L267:
  .L265:
  .L259:
  .L253:
  .L251:
  .L247:
  .L245:
  mov rsp, rbp
  pop rbp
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
  jne .L279
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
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
  mov qword ptr [rbp-96], 0
  jmp .L280
  .L279:
  cmp qword ptr [rbp-72], 0
  jne .L281
  .L279x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L276
  .L281:
  call rt_trap_impossible
  .L282:
  .L280:
  jmp .L278
  .L277:
  cmp qword ptr [rbp-40], 0
  jne .L283
  .L277x:
  mov rax, 0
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
  mov qword ptr [rbp-120], 0
  jmp .L284
  .L283:
  call rt_trap_impossible
  .L284:
  .L278:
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
  .L285:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L286
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  jmp .L287
  .L286:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 10
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L287:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry_lam291
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry_lam291:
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L292
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L293
  .L292:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L293:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_mapAcc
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
  .L288:
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_ensureAcc
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_manifestSchema]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_lookupDepSourceField
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L289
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry_lam291]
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
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L289:
  cmp qword ptr [rbp-104], 0
  jne .L294
  .L289x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-144], rax
  mov rsi, [rbp-32]
  mov rdi, [rbp-144]
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_30]
  mov rsi, rax
  mov rdi, [rbp-144]
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L294:
  call rt_trap_impossible
  .L295:
  .L290:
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
  .L296:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L297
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
  je .L299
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
  mov r9, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_applyDepEntry
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L301
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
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
  jmp .L302
  .L301:
  cmp qword ptr [rbp-176], 0
  jne .L303
  .L301x:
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
  jmp .L296
  .L303:
  call rt_trap_impossible
  .L304:
  .L302:
  jmp .L300
  .L299:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L296
  .L300:
  jmp .L298
  .L297:
  cmp qword ptr [rbp-56], 0
  jne .L305
  .L297x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L306
  .L305:
  call rt_trap_impossible
  .L306:
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectStrings
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectStrings:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L307:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L308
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sameSection
  test rax, rax
  je .L310
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L312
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-40], rax
  jmp .L307
  .L312:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 6
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L310:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L307
  .L311:
  jmp .L309
  .L308:
  cmp qword ptr [rbp-56], 0
  jne .L314
  .L308x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  jmp .L315
  .L314:
  call rt_trap_impossible
  .L315:
  .L309:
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
  .L316:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L317
  lea rax, [rip + .Llit_7]
  jmp .L318
  .L317:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_normalizePath
  .L318:
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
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
  .L319:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L320
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L322
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+56]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 29
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-112]
  mov rdx, [rbp-144]
  mov rcx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L322:
  cmp qword ptr [rbp-80], 0
  jne .L324
  .L322x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L326
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+56]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 29
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-216]
  mov rdx, [rbp-248]
  mov rcx, [rbp-264]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L326:
  cmp qword ptr [rbp-184], 0
  jne .L328
  .L326x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_pathSource
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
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
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  jmp .L329
  .L328:
  call rt_trap_impossible
  .L329:
  .L327:
  jmp .L325
  .L324:
  call rt_trap_impossible
  .L325:
  .L323:
  jmp .L321
  .L320:
  cmp qword ptr [rbp-48], 0
  jne .L330
  .L320x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L332
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-384]
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L334
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+56]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 25
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-464]
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-424]
  mov rdx, [rbp-456]
  mov rcx, [rbp-472]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L334:
  cmp qword ptr [rbp-400], 1
  jne .L336
  .L334x:
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov rax, [rdx+32]
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L338
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-528]
  mov rax, [rdx+56]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 29
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-536]
  mov rdx, [rbp-568]
  mov rcx, [rbp-584]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L338:
  cmp qword ptr [rbp-504], 0
  jne .L340
  .L338x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-624]
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-640]
  mov rax, [rdx+40]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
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
  mov rax, [rbp-672]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  jmp .L341
  .L340:
  call rt_trap_impossible
  .L341:
  .L339:
  jmp .L337
  .L336:
  call rt_trap_impossible
  .L337:
  .L335:
  jmp .L333
  .L332:
  cmp qword ptr [rbp-368], 0
  jne .L342
  .L332x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-696]
  mov rax, [rdx+32]
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 1
  jne .L344
  mov rdx, [rbp-704]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-728]
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-752]
  mov qword ptr [rdx], 2
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-768]
  mov rax, [rdx+40]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-784]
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
  mov rax, [rbp-800]
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-816]
  mov qword ptr [rdx], 0
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  jmp .L345
  .L344:
  cmp qword ptr [rbp-712], 0
  jne .L346
  .L344x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-832]
  mov rax, [rdx+56]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-848]
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx], 24
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-880]
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-840]
  mov rdx, [rbp-872]
  mov rcx, [rbp-888]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L346:
  call rt_trap_impossible
  .L347:
  .L345:
  jmp .L343
  .L342:
  call rt_trap_impossible
  .L343:
  .L333:
  jmp .L331
  .L330:
  call rt_trap_impossible
  .L331:
  .L321:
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
  .L348:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L349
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
  jne .L351
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L352
  .L351:
  cmp qword ptr [rbp-80], 0
  jne .L353
  .L351x:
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-32], rax
  jmp .L348
  .L353:
  call rt_trap_impossible
  .L354:
  .L352:
  jmp .L350
  .L349:
  cmp qword ptr [rbp-48], 0
  jne .L355
  .L349x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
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
  mov qword ptr [rbp-152], 0
  jmp .L356
  .L355:
  call rt_trap_impossible
  .L356:
  .L350:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed_lam370
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed_lam370:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_pathSource
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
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
  mov rax, [rbp-104]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L357:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectStrings
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L358
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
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
  jmp .L359
  .L358:
  cmp qword ptr [rbp-88], 0
  jne .L360
  .L358x:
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
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTables
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L362
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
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
  jmp .L363
  .L362:
  cmp qword ptr [rbp-176], 0
  jne .L364
  .L362x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildTables
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L366
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  jmp .L367
  .L366:
  cmp qword ptr [rbp-256], 0
  jne .L368
  .L366x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed_lam370_1]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  call vuna_Base_x46_Data_x46_List_x46_append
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
  jmp .L369
  .L368:
  call rt_trap_impossible
  .L369:
  .L367:
  jmp .L365
  .L364:
  call rt_trap_impossible
  .L365:
  .L363:
  jmp .L361
  .L360:
  call rt_trap_impossible
  .L361:
  .L359:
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
  .L371:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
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
  .L372:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectDependenciesNamed
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isHexChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isHexChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L373:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
  test rax, rax
  je .L374
  mov rax, 1
  jmp .L375x
  .L374:
  mov rax, [rbp-16]
  cmp rax, 65
  jl .L376
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 70
  setle al
  jmp .L377
  .L376:
  mov rax, 0
  .L377:
  .L375:
  test rax, rax
  je .L378
  .L375x:
  mov rax, 1
  jmp .L379
  .L378:
  mov rax, [rbp-16]
  cmp rax, 97
  jl .L380
  xor rax, rax
  mov r11, [rbp-16]
  cmp r11, 102
  setle al
  jmp .L381
  .L380:
  mov rax, 0
  .L381:
  .L379:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L382:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L383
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
  je .L385
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L382
  .L385:
  mov rax, 0
  .L386:
  jmp .L384
  .L383:
  cmp qword ptr [rbp-32], 0
  jne .L387
  .L383x:
  mov rax, 1
  jmp .L388
  .L387:
  call rt_trap_impossible
  .L388:
  .L384:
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
  .L389:
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L390
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rax, 71
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call rt_eq_int
  test rax, rax
  je .L392
  mov rdi, 7
  mov rsi, 64
  mov rdx, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_substring
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_strUnpack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex
  .L392:
  mov rax, 0
  .L393:
  jmp .L391
  .L390:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-72], rax
  mov rax, 64
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_eq_int
  test rax, rax
  je .L394
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_allHex
  .L394:
  mov rax, 0
  .L395:
  .L391:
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
  .L396:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L397
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validHashText
  test rax, rax
  je .L399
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
  jmp .L400
  .L399:
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 26
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L400:
  jmp .L398
  .L397:
  cmp qword ptr [rbp-48], 0
  jne .L401
  .L397x:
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
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L398:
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
  .L403:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L404
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validHashText
  test rax, rax
  je .L406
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
  jmp .L407
  .L406:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 27
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L407:
  jmp .L405
  .L404:
  cmp qword ptr [rbp-40], 0
  jne .L408
  .L404x:
  mov rax, 0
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
  jmp .L409
  .L408:
  call rt_trap_impossible
  .L409:
  .L405:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependency
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependency:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L410:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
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
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L411
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
  .L411:
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkIdentityForm
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L413
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L414
  .L413:
  cmp qword ptr [rbp-120], 0
  jne .L415
  .L413x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L417
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  call rt_str_eq
  test rax, rax
  je .L419
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 8
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L419:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
  .L417:
  cmp qword ptr [rbp-168], 1
  jne .L421
  .L417x:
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
  jne .L423
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 28
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L423:
  cmp qword ptr [rbp-264], 1
  jne .L425
  .L423x:
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rax, [rbp-240]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  call rt_str_eq
  test rax, rax
  je .L427
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 24
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L427:
  mov rax, [rbp-248]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  call rt_str_eq
  test rax, rax
  je .L429
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 25
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-416]
  mov rdx, [rbp-424]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L429:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
  .L425:
  call rt_trap_impossible
  .L426:
  .L424:
  jmp .L422
  .L421:
  cmp qword ptr [rbp-168], 2
  jne .L431
  .L421x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L433
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-472]
  mov qword ptr [rdx], 28
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-480]
  mov rdx, [rbp-488]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L433:
  cmp qword ptr [rbp-448], 1
  jne .L435
  .L433x:
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov rax, [rbp-432]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  call rt_str_eq
  test rax, rax
  je .L437
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 24
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-544]
  mov rdx, [rbp-552]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L437:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkHashForm
  .L435:
  call rt_trap_impossible
  .L436:
  .L434:
  jmp .L432
  .L431:
  call rt_trap_impossible
  .L432:
  .L422:
  .L418:
  jmp .L416
  .L415:
  call rt_trap_impossible
  .L416:
  .L414:
  .L412:
  mov rsp, rbp
  pop rbp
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
  .L439:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L440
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
  mov rsi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L442
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_depAliasOf
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 7
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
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
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L442:
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependency
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L444
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L445
  .L444:
  cmp qword ptr [rbp-136], 0
  jne .L446
  .L444x:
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L439
  .L446:
  call rt_trap_impossible
  .L447:
  .L445:
  .L443:
  jmp .L441
  .L440:
  cmp qword ptr [rbp-48], 0
  jne .L448
  .L440x:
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
  jmp .L449
  .L448:
  call rt_trap_impossible
  .L449:
  .L441:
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
  .L450:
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
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDepsSeen
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagFormat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagFormat:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L451:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L452
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  test rax, rax
  je .L454
  mov rax, 1
  jmp .L455x
  .L454:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  .L455:
  test rax, rax
  je .L456
  .L455x:
  mov rax, 1
  jmp .L457x
  .L456:
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_str_eq
  .L457:
  test rax, rax
  je .L458
  .L457x:
  mov rax, 1
  jmp .L459x
  .L458:
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call rt_str_eq
  .L459:
  test rax, rax
  je .L460
  .L459x:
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
  jmp .L461
  .L460:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 12
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L461:
  jmp .L453
  .L452:
  cmp qword ptr [rbp-40], 0
  jne .L462
  .L452x:
  mov rax, 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L463
  .L462:
  call rt_trap_impossible
  .L463:
  .L453:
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
  .L464:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L465
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  cmp rax, 1
  jl .L467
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
  jmp .L468
  .L467:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 13
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L468:
  jmp .L466
  .L465:
  cmp qword ptr [rbp-40], 0
  jne .L469
  .L465x:
  mov rax, 0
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
  jmp .L470
  .L469:
  call rt_trap_impossible
  .L470:
  .L466:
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
  .L471:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L472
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
  .L472:
  cmp qword ptr [rbp-40], 0
  jne .L474
  .L472x:
  mov rax, 0
  jmp .L475
  .L474:
  call rt_trap_impossible
  .L475:
  .L473:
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
  .L476:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L477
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
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_startsWithSection
  test rax, rax
  je .L479
  mov rax, 1
  jmp .L480
  .L479:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L476
  .L480:
  jmp .L478
  .L477:
  cmp qword ptr [rbp-40], 0
  jne .L481
  .L477x:
  mov rax, 0
  jmp .L482
  .L481:
  call rt_trap_impossible
  .L482:
  .L478:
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
  .L483:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L484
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
  je .L486
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 39
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L486:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L483
  .L484:
  cmp qword ptr [rbp-48], 0
  jne .L488
  .L484x:
  mov rax, 0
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
  mov qword ptr [rbp-120], 0
  jmp .L489
  .L488:
  call rt_trap_impossible
  .L489:
  .L485:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateRootShape
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateRootShape:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L490:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L491
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L493
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
  .L493:
  mov rdi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  call vuna_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_a
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-136]
  call vuna_Base_x46_Class_x46_Eq_x46__x61__x61_
  test rax, rax
  je .L495
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 4
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
  .L495:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_checkRootSections
  .L491:
  cmp qword ptr [rbp-56], 1
  jne .L497
  .L491x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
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
  jmp .L498
  .L497:
  call rt_trap_impossible
  .L498:
  .L492:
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
  .L499:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L500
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
  je .L502
  mov rax, 1
  jmp .L503x
  .L502:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isDigitChar
  .L503:
  test rax, rax
  je .L504
  .L503x:
  mov rax, 1
  jmp .L505x
  .L504:
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 45
  sete al
  .L505:
  test rax, rax
  je .L506
  .L505x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L499
  .L506:
  mov rax, 0
  .L507:
  jmp .L501
  .L500:
  cmp qword ptr [rbp-32], 0
  jne .L508
  .L500x:
  mov rax, 1
  jmp .L509
  .L508:
  call rt_trap_impossible
  .L509:
  .L501:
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
  .L510:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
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
  .L511:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L512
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
  je .L514
  mov rax, 1
  jmp .L515x
  .L514:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isLowerAlphaChar
  .L515:
  test rax, rax
  je .L516
  .L515x:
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
  cmp r11, 95
  sete al
  .L519:
  test rax, rax
  je .L520
  .L519x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L511
  .L520:
  mov rax, 0
  .L521:
  jmp .L513
  .L512:
  cmp qword ptr [rbp-32], 0
  jne .L522
  .L512x:
  mov rax, 1
  jmp .L523
  .L522:
  call rt_trap_impossible
  .L523:
  .L513:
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
  .L524:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L525
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_isUpperAlphaChar
  test rax, rax
  je .L527
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleTail
  .L527:
  mov rax, 0
  .L528:
  jmp .L526
  .L525:
  cmp qword ptr [rbp-32], 0
  jne .L529
  .L525x:
  mov rax, 0
  jmp .L530
  .L529:
  call rt_trap_impossible
  .L530:
  .L526:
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
  .L531:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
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
  .L532:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L533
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
  je .L535
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L532
  .L535:
  mov rax, 0
  .L536:
  jmp .L534
  .L533:
  cmp qword ptr [rbp-32], 0
  jne .L537
  .L533x:
  mov rax, 1
  jmp .L538
  .L537:
  call rt_trap_impossible
  .L538:
  .L534:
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
  .L539:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_splitOnDot
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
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
  .L540:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L541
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
  je .L543
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L540
  .L543:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 36
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L541:
  cmp qword ptr [rbp-40], 0
  jne .L545
  .L541x:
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
  jmp .L546
  .L545:
  call rt_trap_impossible
  .L546:
  .L542:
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
  .L547:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L548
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validModuleName
  test rax, rax
  je .L550
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayerTargets
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L552
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L553
  .L552:
  cmp qword ptr [rbp-120], 0
  jne .L554
  .L552x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_layerHasCycle
  test rax, rax
  je .L556
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 38
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L556:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L547
  .L554:
  call rt_trap_impossible
  .L555:
  .L553:
  jmp .L551
  .L550:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 35
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
  .L551:
  jmp .L549
  .L548:
  cmp qword ptr [rbp-48], 0
  jne .L558
  .L548x:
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
  jmp .L559
  .L558:
  call rt_trap_impossible
  .L559:
  .L549:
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
  .L560:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L561
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L563
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
  .L563:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validPackageName
  test rax, rax
  je .L565
  mov rax, 0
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
  jmp .L566
  .L565:
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 18
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L566:
  .L564:
  jmp .L562
  .L561:
  cmp qword ptr [rbp-56], 0
  jne .L567
  .L561x:
  mov rax, [rbp-16]
  test rax, rax
  je .L569
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  call rt_nat_to_int
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  call rt_gt_int
  jmp .L570
  .L569:
  mov rax, 0
  .L570:
  test rax, rax
  je .L571
  .L570x:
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
  jmp .L572
  .L571:
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 3
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
  .L572:
  jmp .L568
  .L567:
  call rt_trap_impossible
  .L568:
  .L562:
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
  .L573:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L574
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L576
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
  .L576:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L573
  .L574:
  cmp qword ptr [rbp-40], 0
  jne .L578
  .L574x:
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
  jmp .L579
  .L578:
  call rt_trap_impossible
  .L579:
  .L575:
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
  .L580:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L581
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
  je .L583
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L580
  .L583:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 17
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L581:
  cmp qword ptr [rbp-40], 0
  jne .L585
  .L581x:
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
  jmp .L586
  .L585:
  call rt_trap_impossible
  .L586:
  .L582:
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
  .L587:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L588
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateModules
  .L588:
  cmp qword ptr [rbp-40], 0
  jne .L590
  .L588x:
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
  jmp .L591
  .L590:
  call rt_trap_impossible
  .L591:
  .L589:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam597
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam597:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Applicative_83f629f6859439d4_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-264], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Applicative_x46_pure
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam596
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam596:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-128]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateLayers
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam597]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam595
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam595:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDependencies
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam596]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam594
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam594:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateExports
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam595]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam593
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam593:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateMembers
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam594]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-168]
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
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L592:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-40]
  mov rdx, [rbp-88]
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateName
  mov qword ptr [rbp-160], rax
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
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateManifest_lam593]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-176]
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
  .L598:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call rt_str_eq
  test rax, rax
  je .L599
  lea rax, [rip + .Llit_38]
  jmp .L600
  .L599:
  mov rax, [rbp-16]
  .L600:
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
  .L601:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L602
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 47
  jne .L604
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_strPack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_dirResult
  .L604:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L601
  .L602:
  cmp qword ptr [rbp-32], 0
  jne .L606
  .L602x:
  lea rax, [rip + .Llit_39]
  jmp .L607
  .L606:
  call rt_trap_impossible
  .L607:
  .L603:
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
  .L608:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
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
  .L609:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L610
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call rt_str_eq
  test rax, rax
  je .L612
  mov rax, 1
  jmp .L613x
  .L612:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  .L613:
  test rax, rax
  je .L614
  .L613x:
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
  jmp .L615
  .L614:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
  .L615:
  jmp .L611
  .L610:
  cmp qword ptr [rbp-40], 0
  jne .L616
  .L610x:
  mov rax, 0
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
  jmp .L617
  .L616:
  call rt_trap_impossible
  .L617:
  .L611:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam636
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam636:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Applicative_83f629f6859439d4_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_orEmptyList
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_sectionPresent
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_preludeEnabled
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Applicative_x46_pure
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam635
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam635:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagLang
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam636]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-168]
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
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rax, rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagMax
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam635]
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
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-168]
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_validateDiagFormat
  mov qword ptr [rbp-144], rax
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
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam634]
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
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam632
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam632:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam633]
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
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-200]
  mov rdx, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam631
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam631:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
  mov qword ptr [rbp-192], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam632]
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
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-192]
  mov rdx, [rbp-208]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam630
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam630:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-184], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam631]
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
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-184]
  mov rdx, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam629
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam629:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_intField
  mov qword ptr [rbp-176], rax
  mov rdi, 104
  call rt_alloc_fast
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam630]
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
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-176]
  mov rdx, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam628
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam628:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_15]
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
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
  mov qword ptr [rbp-168], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam629]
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
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-168]
  mov rdx, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam627
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam627:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-160], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam628]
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
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-160]
  mov rdx, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam626
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam626:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectTestDependencies
  mov qword ptr [rbp-88], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam627]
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam625
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam625:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam626]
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
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam624
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam624:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_13]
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
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam625]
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
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-144]
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam623
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam623:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_orEmptyList
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam624]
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
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-104]
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam622
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam622:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringListField
  mov qword ptr [rbp-128], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam623]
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
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-128]
  mov rdx, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam621
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam621:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_boolField
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam622]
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
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-120]
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam620
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam620:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_stringField
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam621]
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-112]
  mov rdx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam619
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam619:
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
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_collectLayers
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam620]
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
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-80]
  mov rdx, [rbp-96]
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
  .L618:
  mov rax, [rip + rt_caf_Monad_36d5386002e94315_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check]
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_buildManifest_lam619]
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Monad_x46__x62__x62__x61_
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest_lam638
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest_lam638:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-16]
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
  .L637:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Toml_x46_parseTomlAt
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Frontend_x46_Manifest_x46_parseManifest_lam638]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.section .note.GNU-stack,"",@progbits
