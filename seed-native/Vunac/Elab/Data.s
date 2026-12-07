.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 2
  .ascii "->"
.Llit_1:
  .quad 1
  .ascii "_"
.Llit_2:
  .quad 7
  .ascii "field #"
.Llit_3:
  .quad 67
  .ascii ": the family occurs as a function argument type (negative position)"
.Llit_4:
  .quad 27
  .ascii ": its type sorts into Type "
.Llit_5:
  .quad 30
  .ascii ", above the family level Type "
.Llit_6:
  .quad 93
  .ascii "cannot verify the universe level of its field types; write the constructor type as a Pi chain"
.Llit_7:
  .quad 41
  .ascii "DT: internal: expected a data declaration"
.Llit_8:
  .quad 39
  .ascii "data head registration made no progress"
.Llit_9:
  .quad 27
  .ascii "no failed data declarations"
.Llit_10:
  .quad 37
  .ascii "data head registration fuel exhausted"
.Llit_11:
  .quad 14
  .ascii "record field `"
.Llit_12:
  .quad 29
  .ascii "` references a previous field"
.Llit_13:
  .quad 59
  .ascii "record field table is longer than the constructor telescope"
.Llit_14:
  .quad 36
  .ascii "DT: internal: missing data head for "
.section .text
.globl vuna_Vunac_x46_Elab_x46_Data_x46_checkFieldLinearity
vuna_Vunac_x46_Elab_x46_Data_x46_checkFieldLinearity:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov r12, r8
  mov qword ptr [rbp-56], r9
  .L0:
  mov rax, r12
  shl rax, 1
  sar rax, 1
  test rax, rax
  jle .L1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L3
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  sub r12, 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-56], rax
  jmp .L0
  .L3:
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
  .L4:
  jmp .L2
  .L1:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 4
  jne .L5
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+32]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L7
  test rbx, rbx
  je .L9
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov r12, 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-56], rax
  jmp .L0
  .L9:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 78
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
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L7:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov r12, 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-56], rax
  jmp .L0
  .L8:
  jmp .L6
  .L5:
  mov rax, 0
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
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_kindResultLevel
vuna_Vunac_x46_Elab_x46_Data_x46_kindResultLevel:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L12
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-56], 0
  jmp .L13
  .L12:
  cmp qword ptr [rbp-32], 4
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L11
  .L14:
  lea rax, [rip + rt_zero_ctor]
  .L15:
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_famSpineHead
vuna_Vunac_x46_Elab_x46_Data_x46_famSpineHead:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L17
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L17:
  cmp qword ptr [rbp-40], 6
  jne .L19
  .L17x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L16
  .L19:
  cmp qword ptr [rbp-40], 2
  jne .L21
  .L19x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L21:
  mov rax, 0
  .L22:
  .L20:
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L23:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 15
  jne .L24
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L26
  mov rax, 1
  jmp .L27x
  .L26:
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  .L27:
  test rax, rax
  je .L28
  .L27x:
  mov rax, 1
  jmp .L29
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  jmp .L23
  .L29:
  jmp .L25
  .L24:
  cmp qword ptr [rbp-40], 9
  jne .L30
  .L24x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L32
  mov rax, 1
  jmp .L33
  .L32:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainAlts
  .L33:
  jmp .L31
  .L30:
  cmp qword ptr [rbp-40], 11
  jne .L34
  .L30x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L36
  mov rax, 1
  jmp .L37
  .L36:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-24], rax
  jmp .L23
  .L37:
  jmp .L35
  .L34:
  cmp qword ptr [rbp-40], 10
  jne .L38
  .L34x:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-24], rax
  jmp .L23
  .L38:
  cmp qword ptr [rbp-40], 17
  jne .L40
  .L38x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L42
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L44
  mov rax, 1
  jmp .L45
  .L44:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-208]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainArgs
  .L45:
  jmp .L43
  .L42:
  cmp qword ptr [rbp-192], 0
  jne .L46
  .L42x:
  mov rax, 0
  jmp .L47
  .L46:
  call rt_trap_impossible
  .L47:
  .L43:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 8
  jne .L48
  .L40x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L50
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L52
  mov rax, 1
  jmp .L53
  .L52:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainArgs
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-264], 0
  jne .L54
  .L50x:
  mov rax, 0
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L51:
  jmp .L49
  .L48:
  cmp qword ptr [rbp-40], 7
  jne .L56
  .L48x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainArgs
  .L56:
  cmp qword ptr [rbp-40], 6
  jne .L58
  .L56x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L60
  mov rax, 1
  jmp .L61
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-24], rax
  jmp .L23
  .L61:
  jmp .L59
  .L58:
  cmp qword ptr [rbp-40], 5
  jne .L62
  .L58x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-376]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainSlot
  test rax, rax
  je .L64
  mov rax, 1
  jmp .L65
  .L64:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-24], rax
  jmp .L23
  .L65:
  jmp .L63
  .L62:
  cmp qword ptr [rbp-40], 4
  jne .L66
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-424]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famSpineHead
  test rax, rax
  je .L68
  mov rax, 1
  jmp .L69x
  .L68:
  mov rdi, [rbp-16]
  mov rsi, [rbp-424]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  .L69:
  test rax, rax
  je .L70
  .L69x:
  mov rax, 1
  jmp .L71
  .L70:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-24], rax
  jmp .L23
  .L71:
  jmp .L67
  .L66:
  mov rax, 0
  .L67:
  .L63:
  .L59:
  .L57:
  .L49:
  .L41:
  .L39:
  .L35:
  .L31:
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainArgs
vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L72:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L73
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L75
  mov rax, 1
  jmp .L76
  .L75:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L72
  .L76:
  jmp .L74
  .L73:
  cmp qword ptr [rbp-40], 0
  jne .L77
  .L73x:
  mov rax, 0
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainAlts
vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L80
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
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L82
  mov rax, 1
  jmp .L83
  .L82:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L79
  .L83:
  jmp .L81
  .L80:
  cmp qword ptr [rbp-40], 0
  jne .L84
  .L80x:
  mov rax, 0
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainSlot
vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainSlot:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L86:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L87
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainMaybe
  test rax, rax
  je .L89
  mov rax, 1
  jmp .L90
  .L89:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainMaybe
  .L90:
  jmp .L88
  .L87:
  cmp qword ptr [rbp-40], 0
  jne .L91
  .L87x:
  mov rax, 0
  jmp .L92
  .L91:
  call rt_trap_impossible
  .L92:
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainMaybe
vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomainMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L94
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  .L94:
  cmp qword ptr [rbp-40], 0
  jne .L96
  .L94x:
  mov rax, 0
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_countSurfacePis
vuna_Vunac_x46_Elab_x46_Data_x46_countSurfacePis:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L99
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L101
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call rt_str_eq
  test rax, rax
  je .L103
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L105
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L107
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L109
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_countSurfacePis
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L109:
  mov rax, 0
  .L110:
  jmp .L108
  .L107:
  mov rax, 0
  .L108:
  jmp .L106
  .L105:
  mov rax, 0
  .L106:
  jmp .L104
  .L103:
  mov rax, 0
  .L104:
  jmp .L102
  .L101:
  mov rax, 0
  .L102:
  jmp .L100
  .L99:
  cmp qword ptr [rbp-32], 5
  jne .L111
  .L99x:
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
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+48]
  mov rax, 1
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_countSurfacePis
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L111:
  mov rax, 0
  .L112:
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_countTelePis
vuna_Vunac_x46_Elab_x46_Data_x46_countTelePis:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L113:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L114
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_countTelePis
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L114:
  mov rax, 0
  .L115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsGo
vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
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
  .L116:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 4
  jne .L117
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L119
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call rt_str_eq
  test rax, rax
  je .L121
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L123
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L125
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L127
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  push rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  push rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  push rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  push rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  push rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  push rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov r8, [rbp-296]
  mov r9, [rbp-304]
  call vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder
  add rsp, 48
  jmp .L128
  .L127:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  .L128:
  jmp .L126
  .L125:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L126:
  jmp .L124
  .L123:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  .L124:
  jmp .L122
  .L121:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L122:
  jmp .L120
  .L119:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L120:
  jmp .L118
  .L117:
  cmp qword ptr [rbp-104], 5
  jne .L129
  .L117x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+48]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  push rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  push rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  push rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  push rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  push rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  push rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rcx, [rbp-512]
  mov r8, [rbp-520]
  mov r9, [rbp-528]
  call vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder
  add rsp, 48
  jmp .L130
  .L129:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L130:
  .L118:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder_lam132
vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder_lam132:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov r13, [rdi+32]
  mov r12, [rdi+40]
  mov rbx, [rdi+48]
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
  mov qword ptr [rbp-104], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov r14, [rdx+8]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-112]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxBind
  mov qword ptr [rbp-136], rax
  cmp r13, r12
  jge .L133
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rax, r13
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], r12
  mov qword ptr [rbp-184], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  push rax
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
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov r8, r12
  mov r9, rbx
  call vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsGo
  add rsp, 32
  jmp .L134
  .L133:
  mov rdi, r14
  mov rsi, rbx
  call vuna_Vunac_x46_Core_x46_Term_x46_levelLt
  test rax, rax
  je .L135
  mov rax, 1
  jmp .L136
  .L135:
  mov rdi, r14
  mov rsi, rbx
  call vuna_Vunac_x46_Core_x46_Term_x46_levelEq
  .L136:
  test rax, rax
  je .L137
  mov rdi, [rbp-56]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_famAsPiDomain
  test rax, rax
  je .L139
  mov rax, r13
  sub rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 92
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
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L139:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-320], rax
  mov rax, r13
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-336], r12
  mov qword ptr [rbp-344], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  push rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  push rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  push rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  push rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, [rbp-328]
  mov r8, r12
  mov r9, rbx
  call vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsGo
  add rsp, 32
  .L140:
  jmp .L138
  .L137:
  mov rax, r13
  sub rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  mov rdi, r14
  call vuna_Vunac_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov qword ptr [rbp-400], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  mov rdi, rbx
  call vuna_Vunac_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov qword ptr [rbp-408], 0
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_str_concat
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 90
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L138:
  .L134:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder
vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder:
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
  .L131:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Elab_x46_Term_x46_checkType
  mov qword ptr [rbp-112], rax
  mov rdi, 96
  call rt_alloc_fast
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsBinder_lam132]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+88], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.globl vuna_Vunac_x46_Elab_x46_Data_x46_checkCtorFieldSorts
vuna_Vunac_x46_Elab_x46_Data_x46_checkCtorFieldSorts:
  push rbp
  mov rbp, rsp
  sub rsp, 240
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
  .L141:
  mov rdi, [rbp-88]
  call vuna_Vunac_x46_Elab_x46_Data_x46_countSurfacePis
  cmp rax, [rbp-80]
  je .L142
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 90
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L142:
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp+24], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov r9, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_ctorFieldSortsGo
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam153
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam153:
  push rbp
  mov rbp, rsp
  sub rsp, 160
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_teleOfType
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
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
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam152
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam152:
  push rbp
  mov rbp, rsp
  sub rsp, 144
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_checkFieldLinearity
  mov qword ptr [rbp-128], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam153]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam147
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam147:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rbx, [rdi+32]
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
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, 0
  mov rdx, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_zonkTerm
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dropParams
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_resultSpine
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-24]
  call rt_str_neq
  test rax, rax
  je .L148
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 89
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  jmp .L149
  .L148:
  mov rdi, [rbp-152]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-224], rax
  mov qword ptr [rbp-232], rbx
  mov rdi, rax
  mov rsi, rbx
  call rt_neq_int
  test rax, rax
  je .L150
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 91
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  jmp .L151
  .L150:
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_emptyCtx]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-312], rax
  mov qword ptr [rbp-320], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-120]
  call vuna_Vunac_x46_Elab_x46_Data_x46_countTelePis
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-360]
  push rax
  mov rax, [rbp-352]
  push rax
  mov rax, [rbp-344]
  push rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, [rbp-312]
  mov rcx, rbx
  mov r8, [rbp-328]
  mov r9, [rbp-336]
  call vuna_Vunac_x46_Elab_x46_Data_x46_checkCtorFieldSorts
  add rsp, 32
  mov qword ptr [rbp-376], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam152]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L151:
  .L149:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor:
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
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L144:
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_hasFamParams
  test rax, rax
  je .L145
  mov rax, [rbp-96]
  jmp .L146
  .L145:
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_prependFamParams
  .L146:
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_emptyCtx]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Term_x46_checkType
  mov qword ptr [rbp-152], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor_lam147]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo_lam158
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo_lam158:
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
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo_lam157
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo_lam157:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov r9, [rbp-144]
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo
  add rsp, 16
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo_lam158]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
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
  .L154:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L155
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  push rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  push rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, [rbp-152]
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabCtor
  add rsp, 16
  mov qword ptr [rbp-176], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo_lam157]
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L155:
  cmp qword ptr [rbp-88], 0
  jne .L159
  .L155x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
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
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L156:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabCtors
vuna_Vunac_x46_Elab_x46_Data_x46_elabCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L161:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_globalLookup
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L162
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  jmp .L163
  .L162:
  cmp qword ptr [rbp-112], 0
  jne .L164
  .L162x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L165
  .L164:
  call rt_trap_impossible
  .L165:
  .L163:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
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
  mov rax, [rbp-200]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, [rbp-184]
  mov r9, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_elabCtorsGo
.globl vuna_Vunac_x46_Elab_x46_Data_x46_dataIsNewtype
vuna_Vunac_x46_Elab_x46_Data_x46_dataIsNewtype:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L166:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L167
  mov rax, 0
  jmp .L168
  .L167:
  cmp qword ptr [rbp-32], 1
  jne .L169
  .L167x:
  mov rax, 1
  jmp .L170
  .L169:
  call rt_trap_impossible
  .L170:
  .L168:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead_lam176
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead_lam176:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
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
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, 0
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_zonkTerm
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_prependParams
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_splitKind
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_kindWellFormed
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L177
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-96]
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
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L171:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L172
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
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov rdx, [rbp-64]
  mov rax, [rdx+72]
  mov rdx, [rbp-64]
  mov rax, [rdx+80]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_redeclareBannedName
  test rax, rax
  je .L174
  mov rdi, [rbp-152]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L174:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_emptyCtx]
  mov rdx, [rbp-24]
  mov rcx, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Term_x46_checkType
  mov qword ptr [rbp-200], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead_lam176]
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
  mov rax, [rbp-152]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L172:
  cmp rbx, 5
  jne .L179
  .L172x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-224]
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_redeclareBannedName
  test rax, rax
  je .L181
  mov rdi, [rbp-272]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-304]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L181:
  mov rax, [rbp-232]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_prependParams
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-232]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_kindWellFormed
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L183
  mov rdi, [rbp-272]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L183:
  mov rax, [rbp-224]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-488], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L184:
  .L182:
  jmp .L180
  .L179:
  cmp rbx, 1
  jne .L185
  .L179x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L185:
  cmp rbx, 2
  jne .L187
  .L185x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L187:
  cmp rbx, 3
  jne .L189
  .L187x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L189:
  cmp rbx, 4
  jne .L191
  .L189x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L191:
  cmp rbx, 6
  jne .L193
  .L191x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-56]
  mov qword ptr [rbp-752], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L193:
  cmp rbx, 7
  jne .L195
  .L193x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-800], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L195:
  call rt_trap_impossible
  .L196:
  .L194:
  .L192:
  .L190:
  .L188:
  .L186:
  .L180:
  .L173:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsRound
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsRound:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L197:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L198
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L200
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-136]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L197
  .L200:
  cmp qword ptr [rbp-104], 1
  jne .L202
  .L200x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov qword ptr [rbp-48], rdx
  jmp .L197
  .L202:
  call rt_trap_impossible
  .L203:
  .L201:
  jmp .L199
  .L198:
  cmp qword ptr [rbp-64], 0
  jne .L204
  .L198x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-232], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L205
  .L204:
  call rt_trap_impossible
  .L205:
  .L199:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsNoProgress
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsNoProgress:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L206:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L207
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHead
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L209
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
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
  jmp .L210
  .L209:
  cmp qword ptr [rbp-80], 0
  jne .L211
  .L209x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L211:
  call rt_trap_impossible
  .L212:
  .L210:
  jmp .L208
  .L207:
  cmp qword ptr [rbp-48], 0
  jne .L213
  .L207x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L213:
  call rt_trap_impossible
  .L214:
  .L208:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsFuel
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L215:
  test rbx, rbx
  jg .L216
  .L215x:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L216:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L218
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-120], 0
  jmp .L219
  .L218:
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsRound
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L220
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L221
  .L220:
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L222
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-200]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsNoProgress
  .L222:
  sub rbx, 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-48], rax
  jmp .L215
  .L221:
  .L219:
  .L217:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeads
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeads:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L224:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeadsFuel
.globl vuna_Vunac_x46_Elab_x46_Data_x46_skipParamPis
vuna_Vunac_x46_Elab_x46_Data_x46_skipParamPis:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  .L225:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L226
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  test rdi, rdi
  jg .L228
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L229
  .L228:
  sub rdi, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  jmp .L225
  .L229:
  jmp .L227
  .L226:
  mov rax, [rbp-24]
  .L227:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_recordFieldIndependent
vuna_Vunac_x46_Elab_x46_Data_x46_recordFieldIndependent:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L230:
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_shift
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_hasNegativeVar
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
.globl vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo_lam238
vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo_lam238:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_shift
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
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
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo
vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L231:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L232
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
  cmp qword ptr [rbp-80], 4
  jne .L234
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_recordFieldIndependent
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Core_x46_not
  test rax, rax
  je .L236
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rsi, [rdx]
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L236:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo
  mov qword ptr [rbp-200], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo_lam238]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L234:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L235:
  jmp .L233
  .L232:
  cmp qword ptr [rbp-48], 0
  jne .L239
  .L232x:
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-240], 0
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L233:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecord
vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecord:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L241:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Records_x46_lookupRecord
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L242
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L243
  .L242:
  cmp qword ptr [rbp-56], 1
  jne .L244
  .L242x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L246
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L248
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_skipParamPis
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecordGo
  .L248:
  lea rax, [rip + rt_zero_ctor]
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
  .L249:
  jmp .L247
  .L246:
  lea rax, [rip + rt_zero_ctor]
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
  .L247:
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L243:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_sameCtorSet
vuna_Vunac_x46_Elab_x46_Data_x46_sameCtorSet:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L251
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_allMem
  .L251:
  mov rax, 0
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam271
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam271:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-256], 0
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
  mov rax, [rbp-72]
  test rax, rax
  je .L272
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L273
  .L272:
  lea rax, [rip + rt_zero_ctor]
  .L273:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_dataIsNewtype
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_canonicalCtorsFor
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L274
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName_1]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_sameCtorSet
  test rax, rax
  je .L276
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov qword ptr [rbp-320], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-232]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecAddData
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r8, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r9, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies
  jmp .L277
  .L276:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L277:
  jmp .L275
  .L274:
  cmp qword ptr [rbp-248], 0
  jne .L278
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, rax
  mov qword ptr [rbp-448], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-232]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecAddData
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rcx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov r8, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov r9, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L275:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam270
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam270:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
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
  mov qword ptr [rbp-128], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call rt_nat_to_int
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov rcx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecord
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
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam271]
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam291
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam291:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-248], 0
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
  mov rax, [rbp-72]
  test rax, rax
  je .L292
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L293
  .L292:
  lea rax, [rip + rt_zero_ctor]
  .L293:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-200], rax
  mov rax, 1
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
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_canonicalCtorsFor
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L294
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorName_1]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_sameCtorSet
  test rax, rax
  je .L296
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-224]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecAddData
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r8, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov r9, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies
  jmp .L297
  .L296:
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, rax
  mov qword ptr [rbp-408], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L297:
  jmp .L295
  .L294:
  cmp qword ptr [rbp-240], 0
  jne .L298
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-224]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecAddData
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rcx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov r8, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov r9, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies
  jmp .L299
  .L298:
  call rt_trap_impossible
  .L299:
  .L295:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam290
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam290:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov qword ptr [rbp-160], 0
  call rt_nat_to_int
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov rcx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_dtFieldsOfRecord
  mov qword ptr [rbp-184], rax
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
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam291]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+120], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies
vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies:
  push rbp
  mov rbp, rsp
  sub rsp, 1104
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L254
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-120], 0
  jmp .L255
  .L254:
  cmp qword ptr [rbp-72], 1
  jne .L256
  .L254x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L258
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+48]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+56]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+64]
  mov rdx, [rbp-168]
  mov rax, [rdx+72]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_lookupDataHead
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L260
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_splitKind
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  call vuna_Vunac_x46_Elab_x46_Data_x46_kindResultLevel
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L262
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  jmp .L263
  .L262:
  cmp qword ptr [rbp-336], 0
  jne .L264
  .L262x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L263:
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-224]
  test rax, rax
  je .L266
  mov rdi, [rbp-232]
  call vuna_Vunac_x46_Elab_x46_Data_x46_dataIsNewtype
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Core_x46_not
  jmp .L267
  .L266:
  mov rax, 0
  .L267:
  test rax, rax
  je .L268
  .L267x:
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 102
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L268:
  mov rax, [rbp-32]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-440], rax
  sub rsp, 8
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  push rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, [rbp-416]
  mov r8, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r9, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabCtors
  add rsp, 16
  mov qword ptr [rbp-448], rax
  mov rdi, 120
  call rt_alloc_fast
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam270]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+112], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L260:
  cmp qword ptr [rbp-280], 0
  jne .L280
  .L260x:
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call rt_str_concat
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L280:
  call rt_trap_impossible
  .L281:
  .L261:
  jmp .L259
  .L258:
  cmp qword ptr [rbp-176], 5
  jne .L282
  .L258x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+40]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+48]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_lookupDataHead
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L284
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_splitKind
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-600]
  call vuna_Vunac_x46_Elab_x46_Data_x46_kindResultLevel
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L286
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rax, [rdx+8]
  jmp .L287
  .L286:
  cmp qword ptr [rbp-632], 0
  jne .L288
  .L286x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L287:
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-552]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, rax
  mov qword ptr [rbp-688], 0
  call vuna_Vunac_x46_Elab_x46_Records_x46_recordRetType
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-552]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vunac_x46_Elab_x46_Records_x46_recordCtorType
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-736], rax
  mov rdi, rax
  mov qword ptr [rbp-736], 0
  call rt_nat_to_int
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-752], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-848], rax
  sub rsp, 8
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  push rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rcx, [rbp-800]
  mov r8, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov r9, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabCtors
  add rsp, 16
  mov qword ptr [rbp-856], rax
  mov rdi, 112
  call rt_alloc_fast
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-864], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies_lam290]
  mov rdx, [rbp-864]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+104], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L284:
  cmp qword ptr [rbp-576], 0
  jne .L300
  .L284x:
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-880], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rsi, rax
  mov qword ptr [rbp-896], 0
  call rt_str_concat
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_errAt
  .L300:
  call rt_trap_impossible
  .L301:
  .L285:
  jmp .L283
  .L282:
  cmp qword ptr [rbp-176], 1
  jne .L302
  .L282x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L253
  .L302:
  cmp qword ptr [rbp-176], 2
  jne .L304
  .L302x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L253
  .L304:
  cmp qword ptr [rbp-176], 3
  jne .L306
  .L304x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L253
  .L306:
  cmp qword ptr [rbp-176], 4
  jne .L308
  .L306x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L253
  .L308:
  cmp qword ptr [rbp-176], 6
  jne .L310
  .L308x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov rax, [rdx+32]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+40]
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L253
  .L310:
  cmp qword ptr [rbp-176], 7
  jne .L312
  .L310x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+32]
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L253
  .L312:
  call rt_trap_impossible
  .L313:
  .L311:
  .L309:
  .L307:
  .L305:
  .L303:
  .L283:
  .L259:
  jmp .L257
  .L256:
  call rt_trap_impossible
  .L257:
  .L255:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_viaShapeOkWith
vuna_Vunac_x46_Elab_x46_Data_x46_viaShapeOkWith:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L314:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L315
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_lookupUnboxedInfo
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L317
  mov rax, 0
  jmp .L318
  .L317:
  cmp qword ptr [rbp-64], 1
  jne .L319
  .L317x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L321
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L321:
  cmp qword ptr [rbp-112], 0
  jne .L323
  .L321x:
  mov rax, 0
  jmp .L324
  .L323:
  call rt_trap_impossible
  .L324:
  .L322:
  jmp .L320
  .L319:
  call rt_trap_impossible
  .L320:
  .L318:
  jmp .L316
  .L315:
  mov rax, 0
  .L316:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_viaFieldOk
vuna_Vunac_x46_Elab_x46_Data_x46_viaFieldOk:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L325:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_viaShapeOkWith
.globl vuna_Vunac_x46_Elab_x46_Data_x46_checkViaDataDeclsGo
vuna_Vunac_x46_Elab_x46_Data_x46_checkViaDataDeclsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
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
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L326:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L327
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
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L329
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov rax, [rdx+32]
  mov rdx, [rbp-104]
  mov rax, [rdx+40]
  mov rdx, [rbp-104]
  mov rax, [rdx+48]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+56]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+64]
  mov rdx, [rbp-104]
  mov rax, [rdx+72]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  call vuna_Vunac_x46_Elab_x46_Data_x46_dataIsNewtype
  test rax, rax
  je .L331
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L332
  .L331:
  mov rax, 0
  .L332:
  test rax, rax
  je .L333
  .L332x:
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 103
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L333:
  mov rax, [rbp-160]
  test rax, rax
  je .L335
  mov rdi, [rbp-168]
  call vuna_Vunac_x46_Elab_x46_Data_x46_dataIsNewtype
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L336
  .L335:
  mov rax, 0
  .L336:
  test rax, rax
  je .L337
  .L336x:
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 102
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L337:
  mov rax, [rbp-160]
  test rax, rax
  je .L339
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Data_x46_viaFieldOk
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L340
  .L339:
  mov rax, 0
  .L340:
  test rax, rax
  je .L341
  .L340x:
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 101
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L341:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L329:
  cmp qword ptr [rbp-112], 5
  jne .L343
  .L329x:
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
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+48]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  test rax, rax
  je .L345
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 102
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L345:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L343:
  cmp qword ptr [rbp-112], 1
  jne .L347
  .L343x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L347:
  cmp qword ptr [rbp-112], 2
  jne .L349
  .L347x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L349:
  cmp qword ptr [rbp-112], 3
  jne .L351
  .L349x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L351:
  cmp qword ptr [rbp-112], 4
  jne .L353
  .L351x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L353:
  cmp qword ptr [rbp-112], 6
  jne .L355
  .L353x:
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L355:
  cmp qword ptr [rbp-112], 7
  jne .L357
  .L355x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L326
  .L357:
  call rt_trap_impossible
  .L358:
  .L356:
  .L354:
  .L352:
  .L350:
  .L348:
  .L344:
  .L330:
  jmp .L328
  .L327:
  cmp qword ptr [rbp-56], 0
  jne .L359
  .L327x:
  mov rax, 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L360
  .L359:
  call rt_trap_impossible
  .L360:
  .L328:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_checkViaDataDecls
vuna_Vunac_x46_Elab_x46_Data_x46_checkViaDataDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L361:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedFamilySet
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Data_x46_checkViaDataDeclsGo
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam365
vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam365:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam364
vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam364:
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_checkViaDataDecls
  mov qword ptr [rbp-104], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam365]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam363
vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam363:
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
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataBodies
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam364]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas
vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L362:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Data_x46_elabDataHeads
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Data_x46_elabDatas_lam363]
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
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.section .note.GNU-stack,"",@progbits
