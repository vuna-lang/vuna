.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 2
  .ascii "--"
.Llit_1:
  .quad 2
  .ascii "dt"
.Llit_2:
  .quad 34
  .ascii "DT is the only path; drop the flag"
.Llit_3:
  .quad 7
  .ascii "package"
.Llit_4:
  .quad 20
  .ascii "use build or compile"
.Llit_5:
  .quad 5
  .ascii "split"
.Llit_6:
  .quad 82
  .ascii "split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT"
.Llit_7:
  .quad 4
  .ascii "root"
.Llit_8:
  .quad 89
  .ascii "module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files"
.Llit_9:
  .quad 3
  .ascii "out"
.Llit_10:
  .quad 60
  .ascii "pass OUTDIR positionally to compile; build accepts --out DIR"
.Llit_11:
  .quad 12
  .ascii "no-typecheck"
.Llit_12:
  .quad 26
  .ascii "checking is always enabled"
.Llit_13:
  .quad 9
  .ascii "typecheck"
.Llit_14:
  .quad 5
  .ascii "typed"
.Llit_15:
  .quad 19
  .ascii "DT is the only path"
.section .text
.globl vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag:
  mov rax, 4148
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Driver_x46_CliSupport_x46_removedFlagHint
vuna_Vunac_x46_Driver_x46_CliSupport_x46_removedFlagHint:
  mov rax, 4149
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L2
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L3
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L4
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L5
  .L4:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L6
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L7
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L8
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L9
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L10
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L11
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L12
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L14
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L15
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_CliSupport_x46_dashFlag
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L16
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L17
  .L16:
  lea rax, [rip + rt_zero_ctor]
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Driver_x46_CliSupport_x46_removedFlagHint
vuna_gv_Vunac_x46_Driver_x46_CliSupport_x46_removedFlagHint:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Driver_x46_CliSupport_x46_removedFlagHint
.section .note.GNU-stack,"",@progbits
