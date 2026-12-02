.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 2
  .ascii "'a"
.Llit_1:
  .quad 0
  .ascii ""
.Llit_2:
  .quad 1
  .ascii " "
.Llit_3:
  .quad 1
  .ascii "("
.Llit_4:
  .quad 2
  .ascii ", "
.Llit_5:
  .quad 2
  .ascii ") "
.Llit_6:
  .quad 5
  .ascii ") -> "
.Llit_7:
  .quad 5
  .ascii " ref)"
.Llit_8:
  .quad 7
  .ascii " array)"
.Llit_9:
  .quad 5
  .ascii "Obj.t"
.Llit_10:
  .quad 5
  .ascii "float"
.Llit_11:
  .quad 4
  .ascii "bool"
.Llit_12:
  .quad 6
  .ascii "string"
.Llit_13:
  .quad 3
  .ascii "int"
.Llit_14:
  .quad 5
  .ascii " of ("
.Llit_15:
  .quad 1
  .ascii ")"
.Llit_16:
  .quad 4
  .ascii " of "
.Llit_17:
  .quad 3
  .ascii " * "
.Llit_18:
  .quad 3
  .ascii " : "
.Llit_19:
  .quad 3
  .ascii " = "
.Llit_20:
  .quad 5
  .ascii " = { "
.Llit_21:
  .quad 2
  .ascii "; "
.Llit_22:
  .quad 2
  .ascii " }"
.Llit_23:
  .quad 4
  .ascii " = |"
.Llit_24:
  .quad 3
  .ascii " | "
.Llit_25:
  .quad 5
  .ascii "type "
.Llit_26:
  .quad 5
  .ascii "\012and "
.Llit_27:
  .quad 2
  .ascii "\012\012"
.Llit_28:
  .quad 2
  .ascii "{ "
.Llit_29:
  .quad 2
  .ascii " ("
.Llit_30:
  .quad 1
  .ascii "_"
.Llit_31:
  .quad 11
  .ascii "(Obj.magic "
.Llit_32:
  .quad 19
  .ascii "(String.concat \"\" ["
.Llit_33:
  .quad 2
  .ascii "])"
.Llit_34:
  .quad 2
  .ascii ")."
.Llit_35:
  .quad 6
  .ascii " with "
.Llit_36:
  .quad 2
  .ascii "))"
.Llit_37:
  .quad 7
  .ascii "(match "
.Llit_38:
  .quad 6
  .ascii " with\012"
.Llit_39:
  .quad 42
  .ascii "  | _ -> failwith \"DT: impossible branch\"\012"
.Llit_40:
  .quad 4
  .ascii "(if "
.Llit_41:
  .quad 6
  .ascii " then "
.Llit_42:
  .quad 6
  .ascii " else "
.Llit_43:
  .quad 5
  .ascii "(let "
.Llit_44:
  .quad 4
  .ascii " in "
.Llit_45:
  .quad 5
  .ascii "(fun "
.Llit_46:
  .quad 4
  .ascii " -> "
.Llit_47:
  .quad 4
  .ascii "  | "
.Llit_48:
  .quad 1
  .ascii "\012"
.section .text
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_interpose
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_interpose:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L3
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L4
  .L3:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_interpose
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L5
  .L1x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L7:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_interpose
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamDecl
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  mov rax, [rbp-16]
  test rax, rax
  jne .L10
  lea rax, [rip + .Llit_1]
  jmp .L11
  .L10:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, 0
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_range
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L12
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L14
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L14:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  .L15:
  jmp .L13
  .L12:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  .L13:
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_familyTy
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_familyTy:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L17
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L19
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-16]
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L20
  .L19:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsi, [rbp-16]
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  .L20:
  jmp .L18
  .L17:
  cmp qword ptr [rbp-40], 0
  jne .L21
  .L17x:
  mov rax, [rbp-16]
  jmp .L22
  .L21:
  call rt_trap_impossible
  .L22:
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L23:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 9
  jne .L24
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L26
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L27
  .L26:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L27:
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy_2]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L28
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L29
  .L28:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L29:
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_familyTy
  .L24:
  cmp qword ptr [rbp-40], 8
  jne .L30
  .L24x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  jmp .L31
  .L30:
  cmp qword ptr [rbp-40], 7
  jne .L32
  .L30x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  jmp .L33
  .L32:
  cmp qword ptr [rbp-40], 6
  jne .L34
  .L32x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call rt_str_concat
  mov qword ptr [rbp-176], rax
  jmp .L35
  .L34:
  cmp qword ptr [rbp-40], 5
  jne .L36
  .L34x:
  lea rax, [rip + .Llit_9]
  jmp .L37
  .L36:
  cmp qword ptr [rbp-40], 4
  jne .L38
  .L36x:
  lea rax, [rip + .Llit_10]
  jmp .L39
  .L38:
  cmp qword ptr [rbp-40], 3
  jne .L40
  .L38x:
  lea rax, [rip + .Llit_11]
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 2
  jne .L42
  .L40x:
  lea rax, [rip + .Llit_12]
  jmp .L43
  .L42:
  cmp qword ptr [rbp-40], 1
  jne .L44
  .L42x:
  lea rax, [rip + .Llit_13]
  jmp .L45
  .L44:
  cmp qword ptr [rbp-40], 0
  jne .L46
  .L44x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamName
  .L46:
  call rt_trap_impossible
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl_lam53
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl_lam53:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L48:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L49
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L51
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_14]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  jmp .L52
  .L51:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl_lam53]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  .L52:
  jmp .L50
  .L49:
  cmp qword ptr [rbp-56], 0
  jne .L54
  .L49x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L50:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldDecl
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L56:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldDecl
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldDecl
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecl
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L57:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L58
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamDecl
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-56]
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTy
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  jmp .L59
  .L58:
  cmp qword ptr [rbp-40], 1
  jne .L60
  .L58x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamDecl
  mov qword ptr [rbp-104], rax
  mov rsi, [rbp-88]
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_20]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldDecl_2]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L62
  mov rsi, [rbp-128]
  mov rdi, [rbp-120]
  mov r11, [rdi]
  call r11
  jmp .L63
  .L62:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L63:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  jmp .L61
  .L60:
  cmp qword ptr [rbp-40], 0
  jne .L64
  .L60x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L66
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamDecl
  mov qword ptr [rbp-200], rax
  mov rsi, [rbp-168]
  mov rdi, [rbp-200]
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-200]
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  jmp .L67
  .L66:
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_typeParamDecl
  mov qword ptr [rbp-208], rax
  mov rsi, [rbp-168]
  mov rdi, [rbp-208]
  call rt_str_concat
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-208]
  call rt_str_concat
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_ctorDecl_2]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L68
  mov rsi, [rbp-232]
  mov rdi, [rbp-224]
  mov r11, [rdi]
  call r11
  jmp .L69
  .L68:
  sub rsp, 8
  mov rax, [rbp-232]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-224]
  call rt_apply
  add rsp, 16
  .L69:
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-256]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-208]
  call rt_str_concat
  mov qword ptr [rbp-208], rax
  .L67:
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
  .L61:
  .L59:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecl
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecl:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecl
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecls
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L70:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L71
  lea rax, [rip + .Llit_1]
  jmp .L72
  .L71:
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderDecl_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L73
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L74
  .L73:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L74:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  .L72:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldAssign
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldAssign:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldAssign
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L75:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L76
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldAssign_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  jmp .L77
  .L76:
  cmp qword ptr [rbp-32], 2
  jne .L78
  .L76x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L80
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L81
  .L80:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_29]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  .L81:
  jmp .L79
  .L78:
  cmp qword ptr [rbp-32], 1
  jne .L82
  .L78x:
  lea rax, [rip + .Llit_30]
  jmp .L83
  .L82:
  cmp qword ptr [rbp-32], 0
  jne .L84
  .L82x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L83:
  .L79:
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldAssign
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_fieldAssign:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L86:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_binderText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_binderText:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L87:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L88
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-32]
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rsi, [rbp-64]
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-72]
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  jmp .L89
  .L88:
  cmp qword ptr [rbp-56], 0
  jne .L90
  .L88x:
  mov rax, [rbp-32]
  jmp .L91
  .L90:
  call rt_trap_impossible
  .L91:
  .L89:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderArm
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderArm:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderArm
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_binderText
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_binderText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_binderText
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-16], rdi
  .L92:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 13
  jne .L93
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L94
  .L93:
  cmp qword ptr [rbp-32], 12
  jne .L95
  .L93x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  jmp .L96
  .L95:
  cmp qword ptr [rbp-32], 11
  jne .L97
  .L95x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_33]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  jmp .L98
  .L97:
  cmp qword ptr [rbp-32], 10
  jne .L99
  .L97x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_34]
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  jmp .L100
  .L99:
  cmp qword ptr [rbp-32], 9
  jne .L101
  .L99x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordFields
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_str_concat
  mov qword ptr [rbp-168], rax
  jmp .L102
  .L101:
  cmp qword ptr [rbp-32], 8
  jne .L103
  .L101x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordFields
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  jmp .L104
  .L103:
  cmp qword ptr [rbp-32], 7
  jne .L105
  .L103x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L107
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L109
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_str_concat
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_29]
  mov rsi, rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_str_concat
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_str_concat
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_str_concat
  mov qword ptr [rbp-288], rax
  jmp .L110
  .L109:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call rt_str_concat
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_29]
  mov rsi, rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call rt_str_concat
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm_1]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call rt_str_concat
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call rt_str_concat
  mov qword ptr [rbp-296], rax
  .L110:
  jmp .L108
  .L107:
  cmp qword ptr [rbp-248], 0
  jne .L111
  .L107x:
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  jmp .L112
  .L111:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_29]
  mov rsi, rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm_1]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  .L112:
  .L108:
  jmp .L106
  .L105:
  cmp qword ptr [rbp-32], 6
  jne .L113
  .L105x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderArm_1]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  test rax, rax
  je .L115
  lea rax, [rip + .Llit_1]
  jmp .L116
  .L115:
  lea rax, [rip + .Llit_39]
  .L116:
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call rt_str_concat
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_38]
  mov rsi, rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call rt_str_concat
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call rt_str_concat
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call rt_str_concat
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call rt_str_concat
  mov qword ptr [rbp-448], rax
  jmp .L114
  .L113:
  cmp qword ptr [rbp-32], 5
  jne .L117
  .L113x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_41]
  mov rsi, rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_42]
  mov rsi, rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_str_concat
  mov qword ptr [rbp-480], rax
  jmp .L118
  .L117:
  cmp qword ptr [rbp-32], 4
  jne .L119
  .L117x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat
  mov rsi, rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  lea rax, [rip + .Llit_44]
  mov rsi, rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call rt_str_concat
  mov qword ptr [rbp-512], rax
  jmp .L120
  .L119:
  cmp qword ptr [rbp-32], 3
  jne .L121
  .L119x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-520]
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 0
  jne .L123
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-16], rax
  jmp .L92
  .L123:
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_binderText_1]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_joinWith
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_46]
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  .L124:
  jmp .L122
  .L121:
  cmp qword ptr [rbp-32], 2
  jne .L125
  .L121x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  jmp .L126
  .L125:
  cmp qword ptr [rbp-32], 1
  jne .L127
  .L125x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L128
  .L127:
  cmp qword ptr [rbp-32], 0
  jne .L129
  .L127x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L130
  .L129:
  call rt_trap_impossible
  .L130:
  .L128:
  .L126:
  .L122:
  .L120:
  .L118:
  .L114:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
  .L96:
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderArm
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderArm:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L131:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderPat
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_46]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_48]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordField
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordField:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L132:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordField
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordField:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordField
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordFields
vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordFields:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L133:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_recordField_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
vuna_gv_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Ocaml_x46_Render_x46_renderTerm
.section .note.GNU-stack,"",@progbits
