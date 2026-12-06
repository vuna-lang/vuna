.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 2
  .ascii ": "
.Llit_2:
  .quad 1
  .ascii ":"
.Llit_3:
  .quad 1
  .ascii "["
.Llit_4:
  .quad 2
  .ascii "] "
.Llit_5:
  .quad 4
  .ascii "in `"
.Llit_6:
  .quad 1
  .ascii "`"
.Llit_7:
  .quad 73
  .ascii "this is a compiler bug; please report it with the command line and source"
.Llit_8:
  .quad 4
  .ascii "fuel"
.Llit_9:
  .quad 67
  .ascii " ran out of fuel (compiler invariant: the phase must make progress)"
.Llit_10:
  .quad 9
  .ascii "invariant"
.Llit_11:
  .quad 29
  .ascii "internal invariant violated: "
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagNoLoc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagNoLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L0:
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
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
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  mov rax, 0
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-232], rdx
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-280], rdx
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
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_err
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_err:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-136], rdx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-168], rdx
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-184], rdx
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-200], rdx
  mov rax, 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-272], rdx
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
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+128], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_rawAt
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_rawAt:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2:
  mov rax, 0
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-80], rdx
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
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
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-144], rdx
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-160], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-176], rdx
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
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-240], rdx
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-256], rdx
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-304], rdx
  mov rax, 0
  mov qword ptr [rbp-312], rax
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-328], rdx
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-344], rdx
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-360], rdx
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
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+128], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L3:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-344], rax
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
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withSuggestion
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withSuggestion:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L4:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-344], rax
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
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withTrace
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withTrace:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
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
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-344], rax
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
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_primarySpanOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_primarySpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L7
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L9
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L10
  .L9:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L6
  .L10:
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 0
  jne .L11
  .L7x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L12
  .L11:
  call rt_trap_impossible
  .L12:
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_contextPrefixOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_contextPrefixOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L13:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L14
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 2
  jne .L16
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L16:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L13
  .L14:
  cmp qword ptr [rbp-32], 0
  jne .L18
  .L14x:
  lea rax, [rip + .Llit_0]
  jmp .L19
  .L18:
  call rt_trap_impossible
  .L19:
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_locPrefixOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_locPrefixOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L20:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_primarySpanOf
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L21
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rdx, [rbp-48]
  mov rax, [rdx+48]
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L21:
  cmp qword ptr [rbp-32], 0
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_0]
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagText
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagText:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L26
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+40]
  jmp .L27
  .L26:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rsi, [rdx+32]
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rsi, [rdx+40]
  mov rdi, [rbp-56]
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  .L27:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_locPrefixOf
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_contextPrefixOf
  mov rsi, rax
  mov rdi, [rbp-104]
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rsi, [rbp-80]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L28:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-312], rax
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
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withChildren
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withChildren:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L29:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-288], rax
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
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L30:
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L31
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L33
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov rdx, [rbp-184]
  mov rax, [rdx+24]
  mov rdx, [rbp-184]
  mov rax, [rdx+32]
  mov rdx, [rbp-184]
  mov rax, [rdx+40]
  mov rdx, [rbp-184]
  mov rax, [rdx+48]
  mov rax, [rbp-200]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+24]
  mov rdx, [rbp-256]
  mov rax, [rdx+32]
  mov rdx, [rbp-256]
  mov rax, [rdx+40]
  mov rdx, [rbp-256]
  mov rax, [rdx+48]
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov rdx, [rbp-328]
  mov rax, [rdx+16]
  mov rdx, [rbp-328]
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-328]
  mov rax, [rdx+32]
  mov rdx, [rbp-328]
  mov rax, [rdx+40]
  mov rdx, [rbp-328]
  mov rax, [rdx+48]
  mov rax, [rbp-360]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov rdx, [rbp-400]
  mov rax, [rdx+16]
  mov rdx, [rbp-400]
  mov rax, [rdx+24]
  mov rdx, [rbp-400]
  mov rax, [rdx+32]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-400]
  mov rax, [rdx+40]
  mov rdx, [rbp-400]
  mov rax, [rdx+48]
  mov rax, [rbp-440]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov rdx, [rbp-472]
  mov rax, [rdx+16]
  mov rdx, [rbp-472]
  mov rax, [rdx+24]
  mov rdx, [rbp-472]
  mov rax, [rdx+32]
  mov rdx, [rbp-472]
  mov rax, [rdx+40]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-472]
  mov rax, [rdx+48]
  mov rax, [rbp-520]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov rdx, [rbp-544]
  mov rax, [rdx+16]
  mov rdx, [rbp-544]
  mov rax, [rdx+24]
  mov rdx, [rbp-544]
  mov rax, [rdx+32]
  mov rdx, [rbp-544]
  mov rax, [rdx+40]
  mov rdx, [rbp-544]
  mov rax, [rdx+48]
  mov qword ptr [rbp-608], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-664], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L34
  .L33:
  mov rax, [rbp-88]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-720], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-728]
  mov qword ptr [rdx], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L34:
  jmp .L32
  .L31:
  cmp qword ptr [rbp-80], 0
  jne .L35
  .L31x:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-744], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-768], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withSpanFileIfEmpty
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withSpanFileIfEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L37:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabelFileIfEmpty_2]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L38
  mov rsi, [rbp-136]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L39
  .L38:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L39:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-328], rax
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
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_hasPrimaryLabel
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_hasPrimaryLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L41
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L43
  mov rax, 1
  jmp .L44
  .L43:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L40
  .L44:
  jmp .L42
  .L41:
  cmp qword ptr [rbp-32], 0
  jne .L45
  .L41x:
  mov rax, 0
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L42:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_normalizeSite
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_normalizeSite:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_hasPrimaryLabel
  test rax, rax
  je .L48
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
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
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+56]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+64]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+72]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+80]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+88]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+96]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+104]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+112]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov rdx, [rbp-48]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rax, [rdx+128]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-48]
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
  mov rdx, [rbp-200]
  mov rax, [rdx]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+24]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+32]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+40]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+48]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+56]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+64]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+72]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+80]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+88]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+96]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+104]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+112]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-200]
  mov rax, [rdx+120]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov rdx, [rbp-208]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-208]
  jmp .L49
  .L48:
  mov rax, [rbp-16]
  .L49:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabel
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L50:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-136], rax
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+120]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+128]
  mov qword ptr [rbp-344], rax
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
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_normalizeSite
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withAbsent
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withAbsent:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L51:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_hasPrimaryLabel
  test rax, rax
  je .L52
  mov rax, [rbp-24]
  jmp .L53
  .L52:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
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
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+56]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+64]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+72]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+80]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+88]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+96]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+104]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+112]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rdx, [rbp-56]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-48]
  mov rax, [rdx+128]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-56]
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
  mov rdx, [rbp-216]
  mov rax, [rdx]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+24]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+32]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+40]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+48]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+56]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+64]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+72]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+80]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+88]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+96]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+104]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+112]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-216]
  mov rax, [rdx+120]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L54
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L55
  .L54:
  cmp rbx, 2
  jne .L56
  .L54x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L57
  .L56:
  cmp rbx, 1
  jne .L58
  .L56x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L59
  .L58:
  test rbx, rbx
  jne .L60
  .L58x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L61
  .L60:
  call rt_trap_impossible
  .L61:
  .L59:
  .L57:
  .L55:
  mov rdx, [rbp-224]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-224]
  .L53:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withContext
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withContext:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_6]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L63
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabel
  .L63:
  cmp qword ptr [rbp-136], 0
  jne .L65
  .L63x:
  mov rax, [rbp-120]
  jmp .L66
  .L65:
  call rt_trap_impossible
  .L66:
  .L64:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L67:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_hasPrimaryLabel
  test rax, rax
  je .L68
  mov rax, [rbp-24]
  jmp .L69
  .L68:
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
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withLabel
  .L69:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_markInternal
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_markInternal:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L70:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+80]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+88]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-240], rax
  mov rax, 1
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-296], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-376], rdx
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
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+128], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L71:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-24], rax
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
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-80], rdx
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Internal_x36_46_x36_IcCode]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L72
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L74
  mov rsi, [rbp-128]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L75
  .L74:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L75:
  jmp .L73
  .L72:
  call rt_trap_impossible
  .L73:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-136]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagNoLoc
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_markInternal
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L76:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-24], rax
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
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-80], rdx
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Internal_x36_46_x36_IcCode]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L77
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L79
  mov rsi, [rbp-128]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L80
  .L79:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L80:
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-136]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagNoLoc
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_markInternal
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L81:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L82
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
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
  jmp .L83
  .L82:
  cmp qword ptr [rbp-40], 1
  jne .L84
  .L82x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L86
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L87
  .L86:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L87:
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
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L83:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_primaryLabelOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_primaryLabelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L89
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L91
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L92
  .L91:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L88
  .L92:
  jmp .L90
  .L89:
  cmp qword ptr [rbp-32], 0
  jne .L93
  .L89x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L94
  .L93:
  call rt_trap_impossible
  .L94:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagFileOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagFileOf:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_primaryLabelOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L96
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L98
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov rax, [rdx+32]
  mov rdx, [rbp-136]
  mov rax, [rdx+40]
  mov rdx, [rbp-136]
  mov rax, [rdx+48]
  mov rax, [rbp-144]
  jmp .L99
  .L98:
  lea rax, [rip + .Llit_0]
  .L99:
  jmp .L97
  .L96:
  cmp qword ptr [rbp-56], 0
  jne .L100
  .L96x:
  lea rax, [rip + .Llit_0]
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_appendMessage
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withAbsent
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withAbsent:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withAbsent
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withFallbackSpan
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagText
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagText:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_diagText
.section .note.GNU-stack,"",@progbits
