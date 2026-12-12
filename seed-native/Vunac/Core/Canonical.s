.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 28
  .ascii "Vunac.Core.Canonical.encRig\000"
.Llit_2:
  .quad 1
  .ascii "#"
.Llit_3:
  .quad 1
  .ascii ";"
.Llit_4:
  .quad 31
  .ascii "Vunac.Core.Canonical.encBinder\000"
.Llit_5:
  .quad 1
  .ascii "s"
.Llit_6:
  .quad 1
  .ascii ":"
.Llit_7:
  .quad 28
  .ascii "Vunac.Core.Canonical.encArg\000"
.Llit_8:
  .quad 1
  .ascii "["
.Llit_9:
  .quad 31
  .ascii "Vunac.Core.Canonical.encArgsGo\000"
.Llit_10:
  .quad 28
  .ascii "Vunac.Core.Canonical.encAlt\000"
.Llit_11:
  .quad 31
  .ascii "Vunac.Core.Canonical.encAltsGo\000"
.Llit_12:
  .quad 29
  .ascii "Vunac.Core.Canonical.encTerm\000"
.Llit_13:
  .quad 1
  .ascii "i"
.Llit_14:
  .quad 2
  .ascii "b1"
.Llit_15:
  .quad 2
  .ascii "b0"
.Llit_16:
  .quad 28
  .ascii "Vunac.Core.Canonical.decRig\000"
.Llit_17:
  .quad 31
  .ascii "Vunac.Core.Canonical.decBinder\000"
.Llit_18:
  .quad 28
  .ascii "Vunac.Core.Canonical.decArg\000"
.Llit_19:
  .quad 28
  .ascii "Vunac.Core.Canonical.decAlt\000"
.Llit_20:
  .quad 29
  .ascii "Vunac.Core.Canonical.decTerm\000"
.section .text
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_noSpan
vuna_Vunac_x46_Core_x46_Canonical_x46_noSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
vuna_Vunac_x46_Core_x46_Canonical_x46_encRig:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L1
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-48], rax
  mov rdi, 2
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 2
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-120], rax
  mov rdi, 3
  call rt_str_from_int
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 1
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-192], rax
  mov rdi, 1
  call rt_str_from_int
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L6
  .L5:
  test rbx, rbx
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-264], rax
  mov rdi, 0
  call rt_str_from_int
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L8
  .L7:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_encBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
vuna_Vunac_x46_Core_x46_Canonical_x46_encArg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L13
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encArg
  .L13:
  test rbx, rbx
  jne .L15
  .L13x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L16
  .L15:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L16:
  .L14:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rax, [rax]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call rt_str_from_int
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L20
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAltsGo
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Canonical_x46_encAlt
  .L20:
  test rbx, rbx
  jne .L22
  .L20x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L23
  .L22:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4000
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 18
  jne .L25
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, 18
  call rt_str_from_int
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L26
  .L25:
  cmp rbx, 17
  jne .L27
  .L25x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-216], rax
  mov rdi, 17
  call rt_str_from_int
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov rax, [rax]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L28
  .L27:
  cmp rbx, 16
  jne .L29
  .L27x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-400], rax
  mov rdi, 16
  call rt_str_from_int
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-416], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov rax, [rax]
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L30
  .L29:
  cmp rbx, 15
  jne .L31
  .L29x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-600], rax
  mov rdi, 15
  call rt_str_from_int
  mov qword ptr [rbp-608], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L32
  .L31:
  cmp rbx, 14
  jne .L33
  .L31x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-712], rax
  mov rdi, 14
  call rt_str_from_int
  mov qword ptr [rbp-720], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-704]
  test rax, rax
  je .L35
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L36
  .L35:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L36:
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L34
  .L33:
  cmp rbx, 13
  jne .L37
  .L33x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-840], rax
  mov rdi, 13
  call rt_str_from_int
  mov qword ptr [rbp-848], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-856], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-832]
  mov rax, [rax]
  mov qword ptr [rbp-872], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-880], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L38
  .L37:
  cmp rbx, 12
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1024], rax
  mov rdi, 12
  call rt_str_from_int
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1016]
  call rt_str_from_int
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L40
  .L39:
  cmp rbx, 11
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1176], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1184], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1192], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1200], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1208], rax
  mov rdi, 11
  call rt_str_from_int
  mov qword ptr [rbp-1216], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1232], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1176]
  mov rax, [rax]
  mov qword ptr [rbp-1248], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-1256], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1272], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1184]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-1288], rax
  mov rdi, rax
  mov qword ptr [rbp-1288], 0
  call rt_str_from_int
  mov qword ptr [rbp-1296], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1320], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1192]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-1336], rax
  mov rdi, rax
  mov qword ptr [rbp-1336], 0
  call rt_str_from_int
  mov qword ptr [rbp-1344], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rsi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1416], rax
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rsi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, rax
  mov qword ptr [rbp-1432], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1536], rax
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rsi, rax
  mov qword ptr [rbp-1552], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  call rt_alloc32
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], 0
  jmp .L42
  .L41:
  cmp rbx, 10
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1608], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1616], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1624], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1632], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1640], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1648], rax
  mov rdi, 10
  call rt_str_from_int
  mov qword ptr [rbp-1656], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1672], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1616]
  mov rax, [rax]
  mov qword ptr [rbp-1688], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-1696], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1712], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-1720], rax
  mov rdi, [rbp-1624]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_lenOf
  mov qword ptr [rbp-1728], rax
  mov rdi, rax
  mov qword ptr [rbp-1728], 0
  call rt_str_from_int
  mov qword ptr [rbp-1736], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1744], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Canonical_x46_encBinder_2]
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1760], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1632]
  call rt_str_from_int
  mov qword ptr [rbp-1776], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1784], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1640]
  call rt_str_from_int
  mov qword ptr [rbp-1800], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1848], rax
  call rt_alloc32
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1896], rax
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rsi, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, rax
  mov qword ptr [rbp-1912], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encListGo
  mov qword ptr [rbp-1920], rax
  call rt_alloc32
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2016], rax
  call rt_alloc32
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2032], rax
  mov rdi, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rsi, rax
  mov qword ptr [rbp-2032], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2040], rax
  call rt_alloc32
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2072], rax
  call rt_alloc32
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2080], 0
  jmp .L44
  .L43:
  cmp rbx, 9
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2088], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2096], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2104], rax
  mov rdi, 9
  call rt_str_from_int
  mov qword ptr [rbp-2112], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encAlts
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rsi, rax
  mov qword ptr [rbp-2136], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2160], rax
  call rt_alloc32
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2176], rax
  call rt_alloc32
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2184], 0
  jmp .L46
  .L45:
  cmp rbx, 8
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2192], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2200], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2208], rax
  mov rdi, 8
  call rt_str_from_int
  mov qword ptr [rbp-2216], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2192]
  mov rax, [rax]
  mov qword ptr [rbp-2240], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-2248], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2336], rax
  call rt_alloc32
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rbp-2352], rax
  call rt_alloc32
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  jmp .L48
  .L47:
  cmp rbx, 7
  jne .L49
  .L47x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2392], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2400], rax
  mov rdi, 7
  call rt_str_from_int
  mov qword ptr [rbp-2408], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2416], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-2384]
  mov rax, [rax]
  mov qword ptr [rbp-2432], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-2440], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2456], rax
  mov rdi, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encArgs
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2480], rax
  call rt_alloc32
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2528], rax
  call rt_alloc32
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2544], rax
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rbp-2560], rax
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  jmp .L50
  .L49:
  cmp rbx, 6
  jne .L51
  .L49x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2576], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2584], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2592], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2608], rax
  mov rdi, 6
  call rt_str_from_int
  mov qword ptr [rbp-2616], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2640], rax
  mov rdi, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-2648], rax
  mov rdi, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rsi, rax
  mov qword ptr [rbp-2648], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rsi, rax
  mov qword ptr [rbp-2656], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2664], rax
  call rt_alloc32
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2680], rax
  call rt_alloc32
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2696], rax
  call rt_alloc32
  mov qword ptr [rbp-2704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2704], 0
  jmp .L52
  .L51:
  cmp rbx, 5
  jne .L53
  .L51x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2720], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2744], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2752], rax
  mov rdi, 5
  call rt_str_from_int
  mov qword ptr [rbp-2760], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-2768], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2712]
  mov rax, [rax]
  mov qword ptr [rbp-2784], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-2792], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-2800], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2816], rax
  mov rdi, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-2824], rax
  mov rdi, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rsi, rax
  mov qword ptr [rbp-2824], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-2832], rax
  call rt_alloc32
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  call rt_alloc32
  mov qword ptr [rbp-2872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2896], rax
  call rt_alloc32
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2912], rax
  call rt_alloc32
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2928], rax
  call rt_alloc32
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2936], 0
  jmp .L54
  .L53:
  cmp rbx, 4
  jne .L55
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2952], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-2960], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-2968], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2976], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-2984], rax
  mov rdi, 4
  call rt_str_from_int
  mov qword ptr [rbp-2992], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3000], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-3008], rax
  mov rax, [rbp-2944]
  mov rax, [rax]
  mov qword ptr [rbp-3016], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-3024], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-3032], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-3056], rax
  mov rdi, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-3064], rax
  mov rdi, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rsi, rax
  mov qword ptr [rbp-3064], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-3072], rax
  mov rdi, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rsi, rax
  mov qword ptr [rbp-3072], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encRig
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-2952]
  test rax, rax
  je .L57
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3096], rax
  call rt_alloc32
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  jmp .L58
  .L57:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-3112], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3120], rax
  call rt_alloc32
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L58:
  mov qword ptr [rbp-3136], rax
  call rt_alloc32
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rbp-3152], rax
  call rt_alloc32
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3184], rax
  call rt_alloc32
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3200], rax
  call rt_alloc32
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3216], rax
  call rt_alloc32
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3232], rax
  call rt_alloc32
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  jmp .L56
  .L55:
  cmp rbx, 3
  jne .L59
  .L55x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3248], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3256], rax
  mov rdi, 3
  call rt_str_from_int
  mov qword ptr [rbp-3264], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3272], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-3280], rax
  mov rdi, [rbp-3248]
  call rt_str_from_int
  mov qword ptr [rbp-3288], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3304], rax
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3320], rax
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3336], rax
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3368], rax
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rbp-3384], rax
  call rt_alloc32
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov qword ptr [rbp-3384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3392], 0
  jmp .L60
  .L59:
  cmp rbx, 2
  jne .L61
  .L59x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3400], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3408], rax
  mov rdi, 2
  call rt_str_from_int
  mov qword ptr [rbp-3416], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3424], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-3400]
  mov rax, [rax]
  mov qword ptr [rbp-3440], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-3448], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-3456], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3472], rax
  call rt_alloc32
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3488], rax
  call rt_alloc32
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rbp-3504], rax
  call rt_alloc32
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3520], rax
  call rt_alloc32
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3536], rax
  call rt_alloc32
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3544], 0
  mov qword ptr [rbp-3552], rax
  call rt_alloc32
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3568], rax
  call rt_alloc32
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3576], 0
  jmp .L62
  .L61:
  cmp rbx, 1
  jne .L63
  .L61x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3584], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3592], rax
  mov rdi, 1
  call rt_str_from_int
  mov qword ptr [rbp-3600], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3608], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-3616], rax
  mov rdi, [rbp-3584]
  call rt_str_from_int
  mov qword ptr [rbp-3624], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3640], rax
  call rt_alloc32
  mov qword ptr [rbp-3648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3648], 0
  mov qword ptr [rbp-3656], rax
  call rt_alloc32
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3664], 0
  mov qword ptr [rbp-3672], rax
  call rt_alloc32
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3688], rax
  call rt_alloc32
  mov qword ptr [rbp-3696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rbp-3704], rax
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3712], 0
  mov qword ptr [rbp-3720], rax
  call rt_alloc32
  mov qword ptr [rbp-3728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3592]
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3720]
  mov qword ptr [rbp-3720], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3728], 0
  jmp .L64
  .L63:
  test rbx, rbx
  jne .L65
  .L63x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3736], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-3744], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-3760], rax
  mov rdi, 0
  call rt_str_from_int
  mov qword ptr [rbp-3768], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3776], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-3784], rax
  mov rax, [rbp-3736]
  mov rax, [rax]
  mov qword ptr [rbp-3792], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-3800], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-3808], rax
  mov rax, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov qword ptr [rbp-3816], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-3824], rax
  mov rdi, [rbp-3744]
  call rt_str_from_int
  mov qword ptr [rbp-3832], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-3840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3848], rax
  call rt_alloc32
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rbp-3864], rax
  call rt_alloc32
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rbp-3880], rax
  call rt_alloc32
  mov qword ptr [rbp-3888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3880]
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rbp-3896], rax
  call rt_alloc32
  mov qword ptr [rbp-3904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3912], rax
  call rt_alloc32
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rbp-3928], rax
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3936], 0
  mov qword ptr [rbp-3944], rax
  call rt_alloc32
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3952], 0
  mov qword ptr [rbp-3960], rax
  call rt_alloc32
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3968], 0
  mov qword ptr [rbp-3976], rax
  call rt_alloc32
  mov qword ptr [rbp-3984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3976]
  mov qword ptr [rbp-3976], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-3992], rax
  call rt_alloc32
  mov qword ptr [rbp-4000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4000], 0
  jmp .L66
  .L65:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L66:
  .L64:
  .L62:
  .L60:
  .L56:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_encTermBytes
vuna_Vunac_x46_Core_x46_Canonical_x46_encTermBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Canonical_x46_encTerm
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
vuna_Vunac_x46_Core_x46_Canonical_x46_decRig:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L68:
  mov rax, [rbp-16]
  test rax, rax
  jg .L69
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L71
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, 3
  ja .L78
  lea r11, [rip + .L77]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L77:
  .quad .L73
  .quad .L74
  .quad .L75
  .quad .L76
  .L73:
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L79
  .L74:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L79
  .L75:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L79
  .L76:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L79
  .L78:
  lea rax, [rip + rt_zero_ctor]
  .L79:
  jmp .L72
  .L71:
  test rbx, rbx
  jne .L80
  .L71x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L81
  .L80:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L81:
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder
vuna_Vunac_x46_Core_x46_Canonical_x46_decBinder:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  .L82:
  test r13, r13
  jg .L83
  .L82x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L84
  .L83:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L85
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L87
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L88
  .L87:
  test rbx, rbx
  jne .L89
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  call rt_trap_case
  .L90:
  .L88:
  jmp .L86
  .L85:
  test r12, r12
  jne .L91
  .L85x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L92
  .L91:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-56]
  call rt_trap_case
  .L92:
  .L86:
  .L84:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decArg
vuna_Vunac_x46_Core_x46_Canonical_x46_decArg:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  .L93:
  test r13, r13
  jg .L94
  .L93x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L95
  .L94:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L96
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L98
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L99
  .L98:
  test rbx, rbx
  jne .L100
  .L98x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L101
  .L100:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call rt_trap_case
  .L101:
  .L99:
  jmp .L97
  .L96:
  test r12, r12
  jne .L102
  .L96x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L103
  .L102:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L103:
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt
vuna_Vunac_x46_Core_x46_Canonical_x46_decAlt:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L104:
  test rbx, rbx
  jg .L105
  .L104x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L106
  .L105:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L107
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9496
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L109
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L111
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L112
  .L111:
  test r12, r12
  jne .L113
  .L111x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L114
  .L113:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_trap_case
  .L114:
  .L112:
  jmp .L110
  .L109:
  test r13, r13
  jne .L115
  .L109x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L116
  .L115:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call rt_trap_case
  .L116:
  .L110:
  jmp .L108
  .L107:
  test r14, r14
  jne .L117
  .L107x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L118
  .L117:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L118:
  .L108:
  .L106:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4304], 0
  mov qword ptr [rbp-4296], 0
  mov qword ptr [rbp-4280], 0
  mov qword ptr [rbp-4168], 0
  mov qword ptr [rbp-4160], 0
  mov qword ptr [rbp-4144], 0
  mov qword ptr [rbp-4096], 0
  mov qword ptr [rbp-4088], 0
  mov qword ptr [rbp-4072], 0
  mov qword ptr [rbp-3968], 0
  mov qword ptr [rbp-3960], 0
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rbp-3824], 0
  mov qword ptr [rbp-3800], 0
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rbp-3552], 0
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rbp-3272], 0
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L119:
  test rbx, rbx
  jg .L120
  .L119x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L121
  .L120:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decTag
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L122
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, 18
  ja .L144
  lea r11, [rip + .L143]
  jmp qword ptr [r11+rax*8]
  .p2align 3
  .L143:
  .quad .L124
  .quad .L125
  .quad .L126
  .quad .L127
  .quad .L128
  .quad .L129
  .quad .L130
  .quad .L131
  .quad .L132
  .quad .L133
  .quad .L134
  .quad .L135
  .quad .L136
  .quad .L137
  .quad .L138
  .quad .L139
  .quad .L140
  .quad .L141
  .quad .L142
  .L124:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L146
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L148
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L149
  .L148:
  cmp qword ptr [rbp-192], 0
  jne .L150
  .L148x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L151
  .L150:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-192]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_trap_case
  .L151:
  .L149:
  jmp .L147
  .L146:
  cmp qword ptr [rbp-120], 0
  jne .L152
  .L146x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L153
  .L152:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-120]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_trap_case
  .L153:
  .L147:
  jmp .L145
  .L125:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L154
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L155
  .L154:
  cmp qword ptr [rbp-336], 0
  jne .L156
  .L154x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L157
  .L156:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-336]
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  call rt_trap_case
  .L157:
  .L155:
  jmp .L145
  .L126:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 1
  jne .L158
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L159
  .L158:
  cmp qword ptr [rbp-464], 0
  jne .L160
  .L158x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L161
  .L160:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-464]
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  call rt_trap_case
  .L161:
  .L159:
  jmp .L145
  .L127:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 1
  jne .L162
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L163
  .L162:
  cmp qword ptr [rbp-592], 0
  jne .L164
  .L162x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L165
  .L164:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-592]
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  call rt_trap_case
  .L165:
  .L163:
  jmp .L145
  .L128:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  cmp qword ptr [rbp-720], 1
  jne .L166
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  mov qword ptr [rbp-736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L168
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-864], rax
  cmp qword ptr [rbp-864], 1
  jne .L170
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L172
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 1
  jne .L174
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L175
  .L174:
  cmp qword ptr [rbp-1008], 0
  jne .L176
  .L174x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L177
  .L176:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1008]
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  call rt_trap_case
  .L177:
  .L175:
  jmp .L173
  .L172:
  cmp qword ptr [rbp-936], 0
  jne .L178
  .L172x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L179
  .L178:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-936]
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  call rt_trap_case
  .L179:
  .L173:
  jmp .L171
  .L170:
  cmp qword ptr [rbp-864], 0
  jne .L180
  .L170x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L181
  .L180:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-864]
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  call rt_trap_case
  .L181:
  .L171:
  jmp .L169
  .L168:
  cmp qword ptr [rbp-792], 0
  jne .L182
  .L168x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L183
  .L182:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-792]
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  call rt_trap_case
  .L183:
  .L169:
  jmp .L167
  .L166:
  cmp qword ptr [rbp-720], 0
  jne .L184
  .L166x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L185
  .L184:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-720]
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  call rt_trap_case
  .L185:
  .L167:
  jmp .L145
  .L129:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1168], rax
  cmp qword ptr [rbp-1168], 1
  jne .L186
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1192], rax
  mov qword ptr [rbp-1184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 1
  jne .L188
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1312], rax
  cmp qword ptr [rbp-1312], 1
  jne .L190
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1368], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  jmp .L191
  .L190:
  cmp qword ptr [rbp-1312], 0
  jne .L192
  .L190x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L193
  .L192:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1312]
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  call rt_trap_case
  .L193:
  .L191:
  jmp .L189
  .L188:
  cmp qword ptr [rbp-1240], 0
  jne .L194
  .L188x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L195
  .L194:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1240]
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  call rt_trap_case
  .L195:
  .L189:
  jmp .L187
  .L186:
  cmp qword ptr [rbp-1168], 0
  jne .L196
  .L186x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L197
  .L196:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1168]
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  call rt_trap_case
  .L197:
  .L187:
  jmp .L145
  .L130:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov rsi, rax
  mov qword ptr [rbp-1448], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1472], rax
  cmp qword ptr [rbp-1472], 1
  jne .L198
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1496], rax
  mov qword ptr [rbp-1488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1512]
  mov rsi, rax
  mov qword ptr [rbp-1520], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 1
  jne .L200
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1568], rax
  mov qword ptr [rbp-1560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-1584]
  mov rsi, rax
  mov qword ptr [rbp-1592], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decRig
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  cmp qword ptr [rbp-1616], 1
  jne .L202
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1640], rax
  mov qword ptr [rbp-1632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1672], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Canonical_x46_noSpan]
  mov qword ptr [rbp-1680], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  jmp .L203
  .L202:
  cmp qword ptr [rbp-1616], 0
  jne .L204
  .L202x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L205
  .L204:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1616]
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  call rt_trap_case
  .L205:
  .L203:
  jmp .L201
  .L200:
  cmp qword ptr [rbp-1544], 0
  jne .L206
  .L200x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L207
  .L206:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1544]
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  call rt_trap_case
  .L207:
  .L201:
  jmp .L199
  .L198:
  cmp qword ptr [rbp-1472], 0
  jne .L208
  .L198x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L209
  .L208:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1472]
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  call rt_trap_case
  .L209:
  .L199:
  jmp .L145
  .L131:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  mov qword ptr [rbp-1744], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1768], rax
  cmp qword ptr [rbp-1768], 1
  jne .L210
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1792], rax
  mov qword ptr [rbp-1784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1816], rax
  mov rdi, [rbp-1808]
  mov rsi, rax
  mov qword ptr [rbp-1816], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9497
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1840], rax
  cmp qword ptr [rbp-1840], 1
  jne .L212
  mov rdx, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1864], rax
  mov qword ptr [rbp-1856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1888], rax
  call rt_alloc32
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1920]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1936], 0
  jmp .L213
  .L212:
  cmp qword ptr [rbp-1840], 0
  jne .L214
  .L212x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L215
  .L214:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1840]
  mov rdx, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_trap_case
  .L215:
  .L213:
  jmp .L211
  .L210:
  cmp qword ptr [rbp-1768], 0
  jne .L216
  .L210x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L217
  .L216:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1768]
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  call rt_trap_case
  .L217:
  .L211:
  jmp .L145
  .L132:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1944]
  mov rsi, rax
  mov qword ptr [rbp-1952], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1976], rax
  cmp qword ptr [rbp-1976], 1
  jne .L218
  mov rdx, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2000], rax
  mov qword ptr [rbp-1992], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2008], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2024], rax
  mov rdi, [rbp-2016]
  mov rsi, rax
  mov qword ptr [rbp-2024], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9497
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2048], rax
  cmp qword ptr [rbp-2048], 1
  jne .L220
  mov rdx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2072], rax
  mov qword ptr [rbp-2064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2096], rax
  call rt_alloc32
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2144], 0
  jmp .L221
  .L220:
  cmp qword ptr [rbp-2048], 0
  jne .L222
  .L220x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L223
  .L222:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2048]
  mov rdx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  call rt_trap_case
  .L223:
  .L221:
  jmp .L219
  .L218:
  cmp qword ptr [rbp-1976], 0
  jne .L224
  .L218x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L225
  .L224:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-1976]
  mov rdx, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  call rt_trap_case
  .L225:
  .L219:
  jmp .L145
  .L133:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2160], rax
  mov rdi, [rbp-2152]
  mov rsi, rax
  mov qword ptr [rbp-2160], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2184], rax
  cmp qword ptr [rbp-2184], 1
  jne .L226
  mov rdx, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2208], rax
  mov qword ptr [rbp-2200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9498
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2256], rax
  cmp qword ptr [rbp-2256], 1
  jne .L228
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2280], rax
  mov qword ptr [rbp-2272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2352], 0
  jmp .L229
  .L228:
  cmp qword ptr [rbp-2256], 0
  jne .L230
  .L228x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L231
  .L230:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2256]
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  call rt_trap_case
  .L231:
  .L229:
  jmp .L227
  .L226:
  cmp qword ptr [rbp-2184], 0
  jne .L232
  .L226x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L233
  .L232:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2184]
  mov rdx, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  call rt_trap_case
  .L233:
  .L227:
  jmp .L145
  .L134:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2368], rax
  mov rdi, [rbp-2360]
  mov rsi, rax
  mov qword ptr [rbp-2368], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2392], rax
  cmp qword ptr [rbp-2392], 1
  jne .L234
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2416], rax
  mov qword ptr [rbp-2408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2440], rax
  mov rdi, [rbp-2432]
  mov rsi, rax
  mov qword ptr [rbp-2440], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  cmp qword ptr [rbp-2464], 1
  jne .L236
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2488], rax
  mov qword ptr [rbp-2480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2512], rax
  mov rdi, [rbp-2504]
  mov rsi, rax
  mov qword ptr [rbp-2512], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9496
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2536], rax
  cmp qword ptr [rbp-2536], 1
  jne .L238
  mov rdx, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2560], rax
  mov qword ptr [rbp-2552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2568], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2584], rax
  mov rdi, [rbp-2576]
  mov rsi, rax
  mov qword ptr [rbp-2584], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2608], rax
  cmp qword ptr [rbp-2608], 1
  jne .L240
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  mov qword ptr [rbp-2624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2648]
  mov rsi, rax
  mov qword ptr [rbp-2656], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2680], rax
  cmp qword ptr [rbp-2680], 1
  jne .L242
  mov rdx, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2704], rax
  mov qword ptr [rbp-2696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2720], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2752], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2784], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2784]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2800], 0
  jmp .L243
  .L242:
  cmp qword ptr [rbp-2680], 0
  jne .L244
  .L242x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L245
  .L244:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2680]
  mov rdx, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  call rt_trap_case
  .L245:
  .L243:
  jmp .L241
  .L240:
  cmp qword ptr [rbp-2608], 0
  jne .L246
  .L240x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L247
  .L246:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2608]
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  call rt_trap_case
  .L247:
  .L241:
  jmp .L239
  .L238:
  cmp qword ptr [rbp-2536], 0
  jne .L248
  .L238x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L249
  .L248:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2536]
  mov rdx, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  call rt_trap_case
  .L249:
  .L239:
  jmp .L237
  .L236:
  cmp qword ptr [rbp-2464], 0
  jne .L250
  .L236x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L251
  .L250:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2464]
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  call rt_trap_case
  .L251:
  .L237:
  jmp .L235
  .L234:
  cmp qword ptr [rbp-2392], 0
  jne .L252
  .L234x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L253
  .L252:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2392]
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  call rt_trap_case
  .L253:
  .L235:
  jmp .L145
  .L135:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2816], rax
  mov rdi, [rbp-2808]
  mov rsi, rax
  mov qword ptr [rbp-2816], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-2832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2840], rax
  cmp qword ptr [rbp-2840], 1
  jne .L254
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2864], rax
  mov qword ptr [rbp-2856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov rsi, rax
  mov qword ptr [rbp-2888], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2912], rax
  cmp qword ptr [rbp-2912], 1
  jne .L256
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2936], rax
  mov qword ptr [rbp-2928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2952]
  mov rsi, rax
  mov qword ptr [rbp-2960], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9496
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2984], rax
  cmp qword ptr [rbp-2984], 1
  jne .L258
  mov rdx, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3008], rax
  mov qword ptr [rbp-3000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-3032], rax
  mov rdi, [rbp-3024]
  mov rsi, rax
  mov qword ptr [rbp-3032], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9499
  mov qword ptr [rbp-3048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3056], rax
  cmp qword ptr [rbp-3056], 1
  jne .L260
  mov rdx, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3080], rax
  mov qword ptr [rbp-3072], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3088], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3096], rax
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3104], rax
  mov rdi, [rbp-3096]
  mov rsi, rax
  mov qword ptr [rbp-3104], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3128], rax
  cmp qword ptr [rbp-3128], 1
  jne .L262
  mov rdx, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3152], rax
  mov qword ptr [rbp-3144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3160], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-3168], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-3176], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-3184], rax
  mov rax, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3200], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rbp-3224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3248], 0
  jmp .L263
  .L262:
  cmp qword ptr [rbp-3128], 0
  jne .L264
  .L262x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L265
  .L264:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3128]
  mov rdx, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  call rt_trap_case
  .L265:
  .L263:
  jmp .L261
  .L260:
  cmp qword ptr [rbp-3056], 0
  jne .L266
  .L260x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L267
  .L266:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3056]
  mov rdx, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  call rt_trap_case
  .L267:
  .L261:
  jmp .L259
  .L258:
  cmp qword ptr [rbp-2984], 0
  jne .L268
  .L258x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L269
  .L268:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2984]
  mov rdx, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  call rt_trap_case
  .L269:
  .L259:
  jmp .L257
  .L256:
  cmp qword ptr [rbp-2912], 0
  jne .L270
  .L256x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L271
  .L270:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2912]
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  call rt_trap_case
  .L271:
  .L257:
  jmp .L255
  .L254:
  cmp qword ptr [rbp-2840], 0
  jne .L272
  .L254x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L273
  .L272:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-2840]
  mov rdx, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  call rt_trap_case
  .L273:
  .L255:
  jmp .L145
  .L136:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3264], rax
  mov rdi, [rbp-3256]
  mov rsi, rax
  mov qword ptr [rbp-3264], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3288], rax
  cmp qword ptr [rbp-3288], 1
  jne .L274
  mov rdx, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3312], rax
  mov qword ptr [rbp-3304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3320], rax
  mov rax, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3336], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rbp-3344], rax
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3360], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3376], 0
  jmp .L275
  .L274:
  cmp qword ptr [rbp-3288], 0
  jne .L276
  .L274x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L277
  .L276:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3288]
  mov rdx, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  call rt_trap_case
  .L277:
  .L275:
  jmp .L145
  .L137:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3384], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3392], rax
  mov rdi, [rbp-3384]
  mov rsi, rax
  mov qword ptr [rbp-3392], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3416], rax
  cmp qword ptr [rbp-3416], 1
  jne .L278
  mov rdx, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3440], rax
  mov qword ptr [rbp-3432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3448], rax
  mov rax, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rbp-3456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3464], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-3472], rax
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov qword ptr [rbp-3480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3488], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3488], 0
  mov qword ptr [rbp-3496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3504], 0
  jmp .L279
  .L278:
  cmp qword ptr [rbp-3416], 0
  jne .L280
  .L278x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L281
  .L280:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3416]
  mov rdx, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  call rt_trap_case
  .L281:
  .L279:
  jmp .L145
  .L138:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3512], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3520], rax
  mov rdi, [rbp-3512]
  mov rsi, rax
  mov qword ptr [rbp-3520], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decBool
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3544], rax
  cmp qword ptr [rbp-3544], 1
  jne .L282
  mov rdx, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3568], rax
  mov qword ptr [rbp-3560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3576], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rbp-3584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rbp-3600], rax
  mov rax, [rbp-3576]
  mov qword ptr [rbp-3576], 0
  mov qword ptr [rbp-3608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3616], rax
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov rdx, [rbp-3616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3632], 0
  jmp .L283
  .L282:
  cmp qword ptr [rbp-3544], 0
  jne .L284
  .L282x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L285
  .L284:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3544]
  mov rdx, [rbp-3536]
  mov qword ptr [rbp-3536], 0
  call rt_trap_case
  .L285:
  .L283:
  jmp .L145
  .L139:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3640], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3648], rax
  mov rdi, [rbp-3640]
  mov rsi, rax
  mov qword ptr [rbp-3648], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3672], rax
  cmp qword ptr [rbp-3672], 1
  jne .L286
  mov rdx, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3696], rax
  mov qword ptr [rbp-3688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3712], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rbp-3720], rax
  mov rdi, [rbp-3712]
  mov rsi, rax
  mov qword ptr [rbp-3720], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3744], rax
  cmp qword ptr [rbp-3744], 1
  jne .L288
  mov rdx, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3768], rax
  mov qword ptr [rbp-3760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3784], rax
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rbp-3792], rax
  mov rdi, [rbp-3784]
  mov rsi, rax
  mov qword ptr [rbp-3792], 0
  call vuna_Vunac_x46_Core_x46_Canonical_x46_decTerm
  mov qword ptr [rbp-3808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3816], rax
  cmp qword ptr [rbp-3816], 1
  jne .L290
  mov rdx, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3840], rax
  mov qword ptr [rbp-3832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3848], rax
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rbp-3856], rax
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rbp-3864], rax
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rbp-3872], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3880], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rbp-3888], rax
  mov rax, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rbp-3896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3904], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov rdx, [rbp-3904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3920], 0
  jmp .L291
  .L290:
  cmp qword ptr [rbp-3816], 0
  jne .L292
  .L290x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L293
  .L292:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3816]
  mov rdx, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  call rt_trap_case
  .L293:
  .L291:
  jmp .L289
  .L288:
  cmp qword ptr [rbp-3744], 0
  jne .L294
  .L288x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L295
  .L294:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3744]
  mov rdx, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  call rt_trap_case
  .L295:
  .L289:
  jmp .L287
  .L286:
  cmp qword ptr [rbp-3672], 0
  jne .L296
  .L286x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L297
  .L296:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-3672]
  mov rdx, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  call rt_trap_case
  .L297:
  .L287:
  jmp .L145
  .L140:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3928], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-3936], rax
  mov rdi, [rbp-3928]
  mov rsi, rax
  mov qword ptr [rbp-3936], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-3952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 1
  jne .L298
  mov rdx, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3984], rax
  mov qword ptr [rbp-3976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3992], rax
  mov rax, [rbp-3984]
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-4000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4008], 0
  mov qword ptr [rbp-4016], rax
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rbp-4024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4032], rax
  mov rax, [rbp-4016]
  mov qword ptr [rbp-4016], 0
  mov rdx, [rbp-4032]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4024]
  mov qword ptr [rbp-4024], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4032], 0
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4048], 0
  jmp .L299
  .L298:
  test r15, r15
  jne .L300
  .L298x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L301
  .L300:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  call rt_trap_case
  .L301:
  .L299:
  jmp .L145
  .L141:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4056], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-4064], rax
  mov rdi, [rbp-4056]
  mov rsi, rax
  mov qword ptr [rbp-4064], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decStr
  mov qword ptr [rbp-4080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L302
  mov rdx, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4112], rax
  mov qword ptr [rbp-4104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4128], rax
  mov rax, [rbp-4120]
  mov qword ptr [rbp-4120], 0
  mov qword ptr [rbp-4136], rax
  mov rdi, [rbp-4128]
  mov rsi, rax
  mov qword ptr [rbp-4136], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decList_x36_s9497
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L304
  mov rdx, [rbp-4152]
  mov qword ptr [rbp-4152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4184], rax
  mov qword ptr [rbp-4176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4192], rax
  mov rax, [rbp-4112]
  mov qword ptr [rbp-4112], 0
  mov qword ptr [rbp-4200], rax
  mov rax, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov qword ptr [rbp-4208], rax
  call rt_alloc32
  mov qword ptr [rbp-4216], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-4200]
  mov qword ptr [rbp-4200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rbp-4224], rax
  mov rax, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov qword ptr [rbp-4232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4240], rax
  mov rax, [rbp-4224]
  mov qword ptr [rbp-4224], 0
  mov rdx, [rbp-4240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4232]
  mov qword ptr [rbp-4232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4240], 0
  mov qword ptr [rbp-4248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4248]
  mov qword ptr [rbp-4248], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4256], 0
  jmp .L305
  .L304:
  test r13, r13
  jne .L306
  .L304x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L307
  .L306:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-4152]
  mov qword ptr [rbp-4152], 0
  call rt_trap_case
  .L307:
  .L305:
  jmp .L303
  .L302:
  test r14, r14
  jne .L308
  .L302x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L309
  .L308:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  call rt_trap_case
  .L309:
  .L303:
  jmp .L145
  .L142:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4264], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-4272], rax
  mov rdi, [rbp-4264]
  mov rsi, rax
  mov qword ptr [rbp-4272], 0
  call vuna_Vunac_x46_Base_x46_Encoding_x46_decInt
  mov qword ptr [rbp-4288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L310
  mov rdx, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4320], rax
  mov qword ptr [rbp-4312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4328], rax
  mov rax, [rbp-4320]
  mov qword ptr [rbp-4320], 0
  mov qword ptr [rbp-4336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4344], 0
  mov qword ptr [rbp-4352], rax
  mov rax, [rbp-4328]
  mov qword ptr [rbp-4328], 0
  mov qword ptr [rbp-4360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4368], rax
  mov rax, [rbp-4352]
  mov qword ptr [rbp-4352], 0
  mov rdx, [rbp-4368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4360]
  mov qword ptr [rbp-4360], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4368], 0
  mov qword ptr [rbp-4376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4376]
  mov qword ptr [rbp-4376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4384], 0
  jmp .L311
  .L310:
  test r12, r12
  jne .L312
  .L310x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L313
  .L312:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  call rt_trap_case
  .L313:
  .L311:
  jmp .L145
  .L144:
  lea rax, [rip + rt_zero_ctor]
  .L145:
  jmp .L123
  .L122:
  cmp qword ptr [rbp-48], 0
  jne .L314
  .L122x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L315
  .L314:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L315:
  .L123:
  .L121:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
