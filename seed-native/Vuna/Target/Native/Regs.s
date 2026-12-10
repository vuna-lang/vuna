.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 3
  .ascii "sub"
.Llit_1:
  .quad 3
  .ascii "add"
.Llit_2:
  .quad 3
  .ascii "xor"
.Llit_3:
  .quad 2
  .ascii "ja"
.Llit_4:
  .quad 2
  .ascii "jg"
.Llit_5:
  .quad 3
  .ascii "jle"
.Llit_6:
  .quad 3
  .ascii "jge"
.Llit_7:
  .quad 2
  .ascii "jl"
.Llit_8:
  .quad 3
  .ascii "jbe"
.Llit_9:
  .quad 3
  .ascii "jae"
.Llit_10:
  .quad 2
  .ascii "jb"
.Llit_11:
  .quad 2
  .ascii "je"
.Llit_12:
  .quad 3
  .ascii "jne"
.Llit_13:
  .quad 2
  .ascii "jz"
.Llit_14:
  .quad 3
  .ascii "jnz"
.Llit_15:
  .quad 2
  .ascii "js"
.Llit_16:
  .quad 3
  .ascii "jns"
.Llit_17:
  .quad 1
  .ascii "x"
.Llit_18:
  .quad 3
  .ascii "shl"
.Llit_19:
  .quad 6
  .ascii "cmovns"
.Llit_20:
  .quad 3
  .ascii "sar"
.Llit_21:
  .quad 5
  .ascii "cmovs"
.Llit_22:
  .quad 4
  .ascii "imul"
.Llit_23:
  .quad 3
  .ascii "and"
.Llit_24:
  .quad 2
  .ascii "or"
.Llit_25:
  .quad 3
  .ascii "shr"
.Llit_26:
  .quad 3
  .ascii "inc"
.Llit_27:
  .quad 3
  .ascii "dec"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxPromoted
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxPromoted:
  mov rax, 7958
  mov [rip + rt_alloc_owner], rax
  mov rax, 5
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxExtraPromoted
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxExtraPromoted:
  mov rax, 7959
  mov [rip + rt_alloc_owner], rax
  mov rax, 2
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_extraPromotableRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_extraPromotableRegs:
  mov rax, 7960
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-24], rdx
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs:
  mov rax, 7961
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-24], rdx
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf:
  mov rax, 7962
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 5
  jne .L3
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L4
  .L3:
  lea rax, [rip + rt_zero_ctor]
  .L4:
  jmp .L2
  .L1:
  lea rax, [rip + rt_zero_ctor]
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe:
  mov rax, 7963
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L6
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L8
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L9
  .L8:
  cmp qword ptr [rbp-64], 0
  jne .L10
  .L8x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L5
  .L10:
  call rt_trap_impossible
  .L11:
  .L9:
  jmp .L7
  .L6:
  cmp qword ptr [rbp-32], 0
  jne .L12
  .L6x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L13
  .L12:
  call rt_trap_impossible
  .L13:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs:
  mov rax, 7964
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 42
  jne .L15
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L15:
  cmp rbx, 41
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L17:
  cmp rbx, 25
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-160], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L19:
  cmp rbx, 24
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L21:
  cmp rbx, 23
  jne .L23
  .L21x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-288], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L23:
  cmp rbx, 22
  jne .L25
  .L23x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L25:
  test rbx, rbx
  jne .L27
  .L25x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-392], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectMaybe
  .L27:
  lea rax, [rip + rt_zero_ctor]
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scoreBump
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scoreBump:
  mov rax, 7965
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L29:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rbx
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9346
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L30
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-56], rax
  mov r11, rbx
  mov rax, [rbp-48]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, r11
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9348
  .L30:
  cmp qword ptr [rbp-40], 0
  jne .L32
  .L30x:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rbx
  mov rdx, 1
  mov rcx, [rbp-16]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert_x36_s9348
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf_lam35
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf_lam35:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov rsi, rdx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scoreBump
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf:
  mov rax, 7966
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L34:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf_lam35_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9347
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoreOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoreOf:
  mov rax, 7967
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L36:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-24]
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9346
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L37
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  jmp .L38
  .L37:
  cmp qword ptr [rbp-40], 0
  jne .L39
  .L37x:
  mov rax, 0
  jmp .L40
  .L39:
  call rt_trap_impossible
  .L40:
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_bestOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_bestOf:
  mov rax, 7968
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L41:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L42
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoreOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L44
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-32], rdx
  jmp .L41
  .L44:
  cmp qword ptr [rbp-88], 1
  jne .L46
  .L44x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L48
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-32], rdx
  jmp .L41
  .L48:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L41
  .L46:
  call rt_trap_impossible
  .L47:
  .L45:
  jmp .L43
  .L42:
  cmp qword ptr [rbp-48], 0
  jne .L50
  .L42x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_withoutInt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_withoutInt:
  mov rax, 7969
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L53
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  cmp rax, [rbp-48]
  jne .L55
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L56
  .L55:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_withoutInt
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L56:
  jmp .L54
  .L53:
  cmp qword ptr [rbp-40], 0
  jne .L57
  .L53x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L58
  .L57:
  call rt_trap_impossible
  .L58:
  .L54:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop:
  mov rax, 7970
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L59:
  mov rax, [rbp-16]
  test rax, rax
  jg .L60
  lea rax, [rip + rt_zero_ctor]
  jmp .L61
  .L60:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_bestOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L62
  lea rax, [rip + rt_zero_ctor]
  jmp .L63
  .L62:
  cmp qword ptr [rbp-72], 1
  jne .L64
  .L62x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  jg .L66
  lea rax, [rip + rt_zero_ctor]
  jmp .L67
  .L66:
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_withoutInt
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L67:
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
  .L63:
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupSlot
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupSlot:
  mov rax, 7971
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L68:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L69
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L71
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L72
  .L71:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L68
  .L72:
  jmp .L70
  .L69:
  cmp qword ptr [rbp-40], 0
  jne .L73
  .L69x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  call rt_trap_impossible
  .L74:
  .L70:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand:
  mov rax, 7972
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L75:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotOffOf
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L76
  mov rax, [rbp-24]
  jmp .L77
  .L76:
  cmp qword ptr [rbp-40], 1
  jne .L78
  .L76x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupSlot
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L80
  mov rax, [rbp-24]
  jmp .L81
  .L80:
  cmp qword ptr [rbp-64], 1
  jne .L82
  .L80x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L83
  .L82:
  call rt_trap_impossible
  .L83:
  .L81:
  jmp .L79
  .L78:
  call rt_trap_impossible
  .L79:
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_mapValueOperands
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_mapValueOperands:
  mov rax, 7973
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L84:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 42
  jne .L85
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L87
  mov rsi, [rbp-72]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L88
  .L87:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L88:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L86
  .L85:
  cmp rbx, 41
  jne .L89
  .L85x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L91
  mov rsi, [rbp-136]
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L92
  .L91:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L92:
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L90
  .L89:
  cmp rbx, 25
  jne .L93
  .L89x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L95
  mov rsi, [rbp-208]
  mov rdi, [rbp-200]
  mov r11, [rdi]
  call r11
  jmp .L96
  .L95:
  sub rsp, 8
  mov rax, [rbp-208]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-200]
  call rt_apply
  add rsp, 16
  .L96:
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L94
  .L93:
  cmp rbx, 24
  jne .L97
  .L93x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-248]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L99
  mov rsi, [rbp-256]
  mov rdi, [rbp-248]
  mov r11, [rdi]
  call r11
  jmp .L100
  .L99:
  sub rsp, 8
  mov rax, [rbp-256]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-248]
  call rt_apply
  add rsp, 16
  .L100:
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L101
  mov rsi, [rbp-280]
  mov rdi, [rbp-272]
  mov r11, [rdi]
  call r11
  jmp .L102
  .L101:
  sub rsp, 8
  mov rax, [rbp-280]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-272]
  call rt_apply
  add rsp, 16
  .L102:
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L98
  .L97:
  cmp rbx, 23
  jne .L103
  .L97x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L105
  mov rsi, [rbp-352]
  mov rdi, [rbp-344]
  mov r11, [rdi]
  call r11
  jmp .L106
  .L105:
  sub rsp, 8
  mov rax, [rbp-352]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-344]
  call rt_apply
  add rsp, 16
  .L106:
  mov qword ptr [rbp-360], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L104
  .L103:
  cmp rbx, 22
  jne .L107
  .L103x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-400]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L109
  mov rsi, [rbp-408]
  mov rdi, [rbp-400]
  mov r11, [rdi]
  call r11
  jmp .L110
  .L109:
  sub rsp, 8
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L110:
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L108
  .L107:
  test rbx, rbx
  jne .L111
  .L107x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L113
  mov rsi, [rbp-456]
  mov rdi, [rbp-448]
  mov r11, [rdi]
  call r11
  jmp .L114
  .L113:
  sub rsp, 8
  mov rax, [rbp-456]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-448]
  call rt_apply
  add rsp, 16
  .L114:
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-472]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L115
  mov rsi, [rbp-480]
  mov rdi, [rbp-472]
  mov r11, [rdi]
  call r11
  jmp .L116
  .L115:
  sub rsp, 8
  mov rax, [rbp-480]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-472]
  call rt_apply
  add rsp, 16
  .L116:
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L112
  .L111:
  mov rax, [rbp-24]
  .L112:
  .L108:
  .L104:
  .L98:
  .L94:
  .L90:
  .L86:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg:
  mov rax, 7974
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L118
  mov rax, 1
  jmp .L119
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L119:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isPromotedReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isPromotedReg:
  mov rax, 7975
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L120:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L121
  mov rax, 1
  jmp .L122x
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L122:
  test rax, rax
  je .L123
  .L122x:
  mov rax, 1
  jmp .L124x
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L124:
  test rax, rax
  je .L125
  .L124x:
  mov rax, 1
  jmp .L126x
  .L125:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L126:
  test rax, rax
  je .L127
  .L126x:
  mov rax, 1
  jmp .L128
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L128:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary:
  mov rax, 7976
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 40
  jne .L130
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L131
  .L130:
  cmp rbx, 39
  jne .L132
  .L130x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L133
  .L132:
  cmp rbx, 56
  jne .L134
  .L132x:
  mov rax, 1
  jmp .L135
  .L134:
  cmp rbx, 38
  jne .L136
  .L134x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L137
  .L136:
  cmp rbx, 37
  jne .L138
  .L136x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L139
  .L138:
  cmp rbx, 36
  jne .L140
  .L138x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L141
  .L140:
  cmp rbx, 35
  jne .L142
  .L140x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L143
  .L142:
  mov rax, 0
  .L143:
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg:
  mov rax, 7977
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L144:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L145
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L147
  mov rax, 1
  jmp .L148
  .L147:
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L148:
  jmp .L146
  .L145:
  cmp rbx, 2
  jne .L149
  .L145x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L149:
  test rbx, rbx
  jne .L151
  .L149x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L151:
  mov rax, 0
  .L152:
  .L150:
  .L146:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg:
  mov rax, 7978
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L153:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 3
  jne .L154
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rbx, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L156
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rbx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  jmp .L157
  .L156:
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L158
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rbx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  jmp .L159
  .L158:
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rbx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rdx+24], rbx
  mov rax, rdx
  .L159:
  .L157:
  jmp .L155
  .L154:
  cmp r12, 2
  jne .L160
  .L154x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L162
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L163
  .L162:
  mov rax, [rbp-176]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L163:
  jmp .L161
  .L160:
  test r12, r12
  jne .L164
  .L160x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L166
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L167
  .L166:
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L167:
  jmp .L165
  .L164:
  mov rax, [rbp-32]
  .L165:
  .L161:
  .L155:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg:
  mov rax, 7979
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L168:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L169
  mov rax, [rbp-24]
  jmp .L170
  .L169:
  mov rax, [rbp-32]
  .L170:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceInstrReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceInstrReg:
  mov rax, 7980
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1184
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L171:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 32
  jne .L172
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L173
  .L172:
  cmp rbx, 31
  jne .L174
  .L172x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L175
  .L174:
  cmp rbx, 30
  jne .L176
  .L174x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L177
  .L176:
  cmp rbx, 16
  jne .L178
  .L176x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L179
  .L178:
  cmp rbx, 15
  jne .L180
  .L178x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L181
  .L180:
  cmp rbx, 14
  jne .L182
  .L180x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L183
  .L182:
  cmp rbx, 12
  jne .L184
  .L182x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L185
  .L184:
  cmp rbx, 11
  jne .L186
  .L184x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L187
  .L186:
  cmp rbx, 10
  jne .L188
  .L186x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L189
  .L188:
  cmp rbx, 9
  jne .L190
  .L188x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L191
  .L190:
  cmp rbx, 8
  jne .L192
  .L190x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-368]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L193
  .L192:
  cmp rbx, 7
  jne .L194
  .L192x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-400]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-408]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L195
  .L194:
  cmp rbx, 6
  jne .L196
  .L194x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-440]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-448]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L197
  .L196:
  cmp rbx, 5
  jne .L198
  .L196x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-480]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-488]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L199
  .L198:
  cmp rbx, 4
  jne .L200
  .L198x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L201
  .L200:
  cmp rbx, 3
  jne .L202
  .L200x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-560]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L203
  .L202:
  cmp rbx, 2
  jne .L204
  .L202x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-600]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-608]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceReg
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L205
  .L204:
  cmp rbx, 1
  jne .L206
  .L204x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-648]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L207
  .L206:
  cmp rbx, 42
  jne .L208
  .L206x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-680]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L209
  .L208:
  cmp rbx, 41
  jne .L210
  .L208x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-728]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L211
  .L210:
  cmp rbx, 25
  jne .L212
  .L210x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-776]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-800], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L213
  .L212:
  cmp rbx, 24
  jne .L214
  .L212x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-816]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-824]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L215
  .L214:
  cmp rbx, 23
  jne .L216
  .L214x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-872]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-896]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L217
  .L216:
  cmp rbx, 22
  jne .L218
  .L216x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-920]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L219
  .L218:
  cmp rbx, 53
  jne .L220
  .L218x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L222
  mov rax, [rbp-24]
  jmp .L223
  .L222:
  mov rax, [rbp-952]
  .L223:
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov rax, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L221
  .L220:
  cmp rbx, 21
  jne .L224
  .L220x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-984]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L226
  mov rax, [rbp-24]
  jmp .L227
  .L226:
  mov rax, [rbp-984]
  .L227:
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1032], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1032]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L225
  .L224:
  cmp rbx, 20
  jne .L228
  .L224x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1056], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-1056]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L230
  mov rax, [rbp-24]
  jmp .L231
  .L230:
  mov rax, [rbp-1056]
  .L231:
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1088], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1088]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L229
  .L228:
  cmp rbx, 17
  jne .L232
  .L228x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1112]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L233
  .L232:
  test rbx, rbx
  jne .L234
  .L232x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1152]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceOperandReg
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L235
  .L234:
  mov rax, [rbp-32]
  .L235:
  .L233:
  .L229:
  .L225:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L203:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  .L187:
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  .L173:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFreeAfter
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFreeAfter:
  mov rax, 7981
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L236:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L237
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L239
  mov rax, 0
  jmp .L240
  .L239:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L241
  mov rax, 1
  jmp .L242
  .L241:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 38
  jne .L243
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L244
  .L243:
  cmp qword ptr [rbp-72], 35
  jne .L245
  .L243x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L246
  .L245:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  test rax, rax
  je .L247
  mov rax, 1
  jmp .L248
  .L247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L236
  .L248:
  .L246:
  .L244:
  .L242:
  .L240:
  jmp .L238
  .L237:
  cmp qword ptr [rbp-40], 0
  jne .L249
  .L237x:
  mov rax, 1
  jmp .L250
  .L249:
  call rt_trap_impossible
  .L250:
  .L238:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass:
  mov rax, 7982
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L251:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L252
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L254
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L256
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L258
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L260
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg
  test rax, rax
  je .L262
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Core_x46_not
  jmp .L263
  .L262:
  mov rax, 0
  .L263:
  test rax, rax
  je .L264
  .L263x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  jmp .L265
  .L264:
  mov rax, 0
  .L265:
  test rax, rax
  je .L266
  .L265x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Core_x46_not
  jmp .L267
  .L266:
  mov rax, 0
  .L267:
  test rax, rax
  je .L268
  .L267x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFreeAfter
  jmp .L269
  .L268:
  mov rax, 0
  .L269:
  test rax, rax
  je .L270
  .L269x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceInstrReg
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L272
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L273
  .L272:
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L273:
  jmp .L271
  .L270:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L271:
  jmp .L261
  .L260:
  cmp qword ptr [rbp-144], 0
  jne .L274
  .L260x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L275
  .L274:
  call rt_trap_impossible
  .L275:
  .L261:
  jmp .L259
  .L258:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L259:
  jmp .L257
  .L256:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L257:
  jmp .L255
  .L254:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L255:
  jmp .L253
  .L252:
  cmp qword ptr [rbp-32], 0
  jne .L276
  .L252x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L277
  .L276:
  call rt_trap_impossible
  .L277:
  .L253:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isRaxMiddle
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isRaxMiddle:
  mov rax, 7983
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L278:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 23
  jne .L279
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L281
  mov rax, 1
  jmp .L282
  .L281:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg
  .L282:
  jmp .L280
  .L279:
  test rbx, rbx
  jne .L283
  .L279x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L285
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg
  .L285:
  mov rax, 0
  .L286:
  jmp .L284
  .L283:
  cmp rbx, 22
  jne .L287
  .L283x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L288
  .L287:
  mov rax, 0
  .L288:
  .L284:
  .L280:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_middleOperandUses
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_middleOperandUses:
  mov rax, 7984
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L289:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L290
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  .L290:
  cmp rbx, 22
  jne .L292
  .L290x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  .L292:
  cmp rbx, 23
  jne .L294
  .L292x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  .L294:
  mov rax, 1
  .L295:
  .L293:
  .L291:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax:
  mov rax, 7985
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L296:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 22
  jne .L297
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L298
  .L297:
  cmp qword ptr [rbp-40], 23
  jne .L299
  .L297x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L301
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L302
  .L301:
  mov rax, [rbp-24]
  .L302:
  jmp .L300
  .L299:
  mov rax, [rbp-24]
  .L300:
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_anyMiddleTouches
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_anyMiddleTouches:
  mov rax, 7986
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L303:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L304
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_middleOperandUses
  test rax, rax
  je .L306
  mov rax, 1
  jmp .L307
  .L306:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L303
  .L307:
  jmp .L305
  .L304:
  cmp qword ptr [rbp-40], 0
  jne .L308
  .L304x:
  mov rax, 0
  jmp .L309
  .L308:
  call rt_trap_impossible
  .L309:
  .L305:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_odd
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_odd:
  mov rax, 7987
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L310:
  xor rax, rax
  mov r11, rdi
  mov r10, rdi
  test r10, r10
  lea r8, [r10+1]
  cmovns r8, r10
  sar r8, 1
  lea r8, [r8+r8*1]
  sub r11, r8
  shl r11, 1
  sar r11, 1
  mov r8, 1
  cmp r11, r8
  sete al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf_lam312
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf_lam312:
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
  mov qword ptr [rdx], 58
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf:
  mov rax, 7988
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L311:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prologueOf_lam312_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_odd
  test rax, rax
  je .L313
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-80], rdx
  mov rax, 8
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L314
  .L313:
  lea rax, [rip + rt_zero_ctor]
  .L314:
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs_lam318
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs_lam318:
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
  mov qword ptr [rdx], 59
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs:
  mov rax, 7989
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L315:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_odd
  test rax, rax
  je .L316
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-56], rdx
  mov rax, 8
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-96], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L317
  .L316:
  lea rax, [rip + rt_zero_ctor]
  .L317:
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs_lam318_1]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_epilogueOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_epilogueOf:
  mov rax, 7990
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L319:
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 56
  mov qword ptr [rbp-192], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps:
  mov rax, 7991
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L320:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L321
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 59
  jne .L323
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 5
  jne .L325
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L327
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 37
  jne .L329
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L329:
  cmp qword ptr [rbp-144], 36
  jne .L331
  .L329x:
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 59
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_teardownInstrs
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L331:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L332:
  .L330:
  jmp .L328
  .L327:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L328:
  jmp .L326
  .L325:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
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
  .L326:
  jmp .L324
  .L323:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L324:
  jmp .L322
  .L321:
  cmp qword ptr [rbp-40], 0
  jne .L333
  .L321x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L334
  .L333:
  call rt_trap_impossible
  .L334:
  .L322:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isArgReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isArgReg:
  mov rax, 7992
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L335:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L336
  mov rax, 1
  jmp .L337x
  .L336:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L337:
  test rax, rax
  je .L338
  .L337x:
  mov rax, 1
  jmp .L339x
  .L338:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L339:
  test rax, rax
  je .L340
  .L339x:
  mov rax, 1
  jmp .L341x
  .L340:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L341:
  test rax, rax
  je .L342
  .L341x:
  mov rax, 1
  jmp .L343x
  .L342:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L343:
  test rax, rax
  je .L344
  .L343x:
  mov rax, 1
  jmp .L345
  .L344:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L345:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isChainDstReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isChainDstReg:
  mov rax, 7993
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L346:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isPromotedReg
  test rax, rax
  je .L347
  mov rax, 1
  jmp .L348
  .L347:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isArgReg
  .L348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_takeRaxChain
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_takeRaxChain:
  mov rax, 7994
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L349:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L350
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L352
  lea rax, [rip + rt_zero_ctor]
  jmp .L353
  .L352:
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L354
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L356
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L358
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L360
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isChainDstReg
  test rax, rax
  je .L362
  mov rdi, [rbp-120]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_anyMiddleTouches
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Core_x46_not
  jmp .L363
  .L362:
  mov rax, 0
  .L363:
  test rax, rax
  je .L364
  .L363x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_anyMiddleTouches
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Core_x46_not
  jmp .L365
  .L364:
  mov rax, 0
  .L365:
  test rax, rax
  je .L366
  .L365x:
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L367
  .L366:
  lea rax, [rip + rt_zero_ctor]
  .L367:
  jmp .L361
  .L360:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isRaxMiddle
  test rax, rax
  je .L368
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L368:
  lea rax, [rip + rt_zero_ctor]
  .L369:
  .L361:
  jmp .L359
  .L358:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isRaxMiddle
  test rax, rax
  je .L370
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L370:
  lea rax, [rip + rt_zero_ctor]
  .L371:
  .L359:
  jmp .L357
  .L356:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isRaxMiddle
  test rax, rax
  je .L372
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L372:
  lea rax, [rip + rt_zero_ctor]
  .L373:
  .L357:
  jmp .L355
  .L354:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isRaxMiddle
  test rax, rax
  je .L374
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L374:
  lea rax, [rip + rt_zero_ctor]
  .L375:
  .L355:
  .L353:
  jmp .L351
  .L350:
  cmp qword ptr [rbp-48], 0
  jne .L376
  .L350x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L377
  .L376:
  call rt_trap_impossible
  .L377:
  .L351:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel:
  mov rax, 7995
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L378:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L379
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L381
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L382
  .L381:
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L383
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L385
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L387
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L389
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, 16
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_takeRaxChain
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L391
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L392
  .L391:
  cmp qword ptr [rbp-224], 1
  jne .L393
  .L391x:
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-288]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L395
  lea rax, [rip + rt_zero_ctor]
  jmp .L396
  .L395:
  mov rax, [rbp-288]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L396:
  mov qword ptr [rbp-392], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  test rax, rax
  je .L397
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax_2]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L399
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r11, [rdi]
  call r11
  jmp .L400
  .L399:
  sub rsp, 8
  mov rax, [rbp-432]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-424]
  call rt_apply
  add rsp, 16
  .L400:
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, rax
  mov qword ptr [rbp-448], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L397:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L398:
  jmp .L394
  .L393:
  call rt_trap_impossible
  .L394:
  .L392:
  jmp .L390
  .L389:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L390:
  jmp .L388
  .L387:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-576], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L388:
  jmp .L386
  .L385:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L386:
  jmp .L384
  .L383:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-656], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L384:
  .L382:
  jmp .L380
  .L379:
  cmp qword ptr [rbp-40], 0
  jne .L401
  .L379x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L380:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainPass
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainPass:
  mov rax, 7996
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L403:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainFuel
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_repMovInstr
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_repMovInstr:
  mov rax, 7997
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L404:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 34
  jne .L405
  mov rax, 1
  jmp .L406
  .L405:
  cmp qword ptr [rbp-32], 33
  jne .L407
  .L405x:
  mov rax, 1
  jmp .L408
  .L407:
  mov rax, 0
  .L408:
  .L406:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov_lam410
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov_lam410:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rdx
  test rsi, rsi
  je .L411
  mov rax, 1
  jmp .L412
  .L411:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_repMovInstr
  .L412:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov:
  mov rax, 7998
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L409:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov_lam410_2]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightPromoteMin
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightPromoteMin:
  mov rax, 7999
  mov [rip + rt_alloc_owner], rax
  mov rax, 4
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg_lam414
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg_lam414:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  test rax, rax
  je .L415
  mov rax, 1
  jmp .L416
  .L415:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  .L416:
  test rax, rax
  je .L417
  mov rax, 1
  jmp .L418
  .L417:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  .L418:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg:
  mov rax, 8000
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L413:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg_lam414]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_overlapsLive
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_overlapsLive:
  mov rax, 8001
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r12, rdx
  mov rbx, rcx
  .L419:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L420
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L422
  mov r11, r12
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, r11
  mov rsi, rax
  call rt_le_int
  jmp .L423
  .L422:
  mov rax, 0
  .L423:
  test rax, rax
  je .L424
  .L423x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_le_int
  jmp .L425
  .L424:
  mov rax, 0
  .L425:
  test rax, rax
  je .L426
  .L425x:
  mov rax, 1
  jmp .L427
  .L426:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  jmp .L419
  .L427:
  jmp .L421
  .L420:
  cmp qword ptr [rbp-56], 0
  jne .L428
  .L420x:
  mov rax, 0
  jmp .L429
  .L428:
  call rt_trap_impossible
  .L429:
  .L421:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickSpillTmpFrom
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickSpillTmpFrom:
  mov rax, 8002
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov r12, r9
  mov rax, [rbp+32]
  mov rbx, rax
  .L430:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L431
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L433
  mov rax, 1
  jmp .L434x
  .L433:
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L434:
  test rax, rax
  je .L435
  .L434x:
  mov rax, 1
  jmp .L436x
  .L435:
  mov rdi, [rbp-88]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg
  .L436:
  test rax, rax
  je .L437
  .L436x:
  mov rax, 1
  jmp .L438x
  .L437:
  mov rdi, [rbp-88]
  mov rsi, [rbp-48]
  mov rdx, r12
  mov rcx, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_overlapsLive
  .L438:
  test rax, rax
  je .L439
  .L438x:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L430
  .L439:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L440:
  jmp .L432
  .L431:
  cmp qword ptr [rbp-80], 0
  jne .L441
  .L431x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L442
  .L441:
  call rt_trap_impossible
  .L442:
  .L432:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickSpillTmp
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickSpillTmp:
  mov rax, 8003
  mov [rip + rt_alloc_owner], rax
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
  .L443:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-88], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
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
  sub rsp, 8
  push rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, [rbp-176]
  mov r8, [rbp-184]
  mov r9, [rbp-192]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickSpillTmpFrom
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween_lam445
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween_lam445:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  test rax, rax
  je .L446
  mov rdi, rdx
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  .L446:
  mov rax, 0
  .L447:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween:
  mov rax, 8004
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L444:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween_lam445_2]
  mov qword ptr [rbp-24], rax
  mov rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift:
  mov rax, 8005
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L448:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L449
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L450
  .L449:
  cmp qword ptr [rbp-40], 0
  jne .L451
  .L449x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L452
  .L451:
  call rt_trap_impossible
  .L452:
  .L450:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad:
  mov rax, 8006
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L453:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L454
  lea rax, [rip + rt_zero_ctor]
  jmp .L455
  .L454:
  cmp qword ptr [rbp-48], 1
  jne .L456
  .L454x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L458
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L460
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 2
  jne .L462
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 5
  jne .L464
  mov rax, [rbp-152]
  cmp rax, rbx
  jne .L466
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L467
  .L466:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L467:
  jmp .L465
  .L464:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L465:
  jmp .L463
  .L462:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-304], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L463:
  jmp .L461
  .L460:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-328], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L461:
  jmp .L459
  .L458:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-352], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L459:
  jmp .L457
  .L456:
  call rt_trap_impossible
  .L457:
  .L455:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheCap
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheCap:
  mov rax, 8007
  mov [rip + rt_alloc_owner], rax
  mov rax, 8
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_regKey
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_regKey:
  mov rax, 8008
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L468:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 15
  jne .L469
  mov rax, 15
  jmp .L470
  .L469:
  cmp rbx, 14
  jne .L471
  .L469x:
  mov rax, 14
  jmp .L472
  .L471:
  cmp rbx, 13
  jne .L473
  .L471x:
  mov rax, 13
  jmp .L474
  .L473:
  cmp rbx, 12
  jne .L475
  .L473x:
  mov rax, 12
  jmp .L476
  .L475:
  cmp rbx, 11
  jne .L477
  .L475x:
  mov rax, 11
  jmp .L478
  .L477:
  cmp rbx, 10
  jne .L479
  .L477x:
  mov rax, 10
  jmp .L480
  .L479:
  cmp rbx, 9
  jne .L481
  .L479x:
  mov rax, 9
  jmp .L482
  .L481:
  cmp rbx, 8
  jne .L483
  .L481x:
  mov rax, 8
  jmp .L484
  .L483:
  cmp rbx, 7
  jne .L485
  .L483x:
  mov rax, 7
  jmp .L486
  .L485:
  cmp rbx, 6
  jne .L487
  .L485x:
  mov rax, 6
  jmp .L488
  .L487:
  cmp rbx, 5
  jne .L489
  .L487x:
  mov rax, 5
  jmp .L490
  .L489:
  cmp rbx, 4
  jne .L491
  .L489x:
  mov rax, 4
  jmp .L492
  .L491:
  cmp rbx, 3
  jne .L493
  .L491x:
  mov rax, 3
  jmp .L494
  .L493:
  cmp rbx, 2
  jne .L495
  .L493x:
  mov rax, 2
  jmp .L496
  .L495:
  cmp rbx, 1
  jne .L497
  .L495x:
  mov rax, 1
  jmp .L498
  .L497:
  test rbx, rbx
  jne .L499
  .L497x:
  mov rax, 0
  jmp .L500
  .L499:
  call rt_trap_impossible
  .L500:
  .L498:
  .L496:
  .L494:
  .L492:
  .L490:
  .L488:
  .L486:
  .L484:
  .L482:
  .L480:
  .L478:
  .L476:
  .L474:
  .L472:
  .L470:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey:
  mov rax, 8009
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L501:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_regKey
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_regKey
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheableReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheableReg:
  mov rax, 8010
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L502:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L503
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  .L503:
  mov rax, 0
  .L504:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheLookup
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheLookup:
  mov rax, 8011
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L505:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L506
  lea rax, [rip + rt_zero_ctor]
  jmp .L507
  .L506:
  cmp qword ptr [rbp-40], 1
  jne .L508
  .L506x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, rbx
  jne .L510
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L511
  .L510:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L505
  .L511:
  jmp .L509
  .L508:
  call rt_trap_impossible
  .L509:
  .L507:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheHas
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheHas:
  mov rax, 8012
  mov [rip + rt_alloc_owner], rax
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
  mov qword ptr [rbp-32], rdx
  .L512:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L513
  mov rax, 0
  jmp .L514
  .L513:
  cmp qword ptr [rbp-48], 1
  jne .L515
  .L513x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  cmp rax, rbx
  jne .L517
  mov rdi, [rbp-24]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  jmp .L518
  .L517:
  mov rax, 0
  .L518:
  test rax, rax
  je .L519
  .L518x:
  mov rax, 1
  jmp .L520
  .L519:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L512
  .L520:
  jmp .L516
  .L515:
  call rt_trap_impossible
  .L516:
  .L514:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cachePut
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cachePut:
  mov rax, 8013
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L521:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheableReg
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L522
  mov rax, 1
  jmp .L523x
  .L522:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheHas
  .L523:
  test rax, rax
  je .L524
  .L523x:
  mov rax, [rbp-32]
  jmp .L525
  .L524:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheCap]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
  .L525:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheDropSlot
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheDropSlot:
  mov rax, 8014
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L526:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L527
  lea rax, [rip + rt_zero_ctor]
  jmp .L528
  .L527:
  cmp qword ptr [rbp-40], 1
  jne .L529
  .L527x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, rbx
  jne .L531
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L526
  .L531:
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, rbx
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheDropSlot
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L532:
  jmp .L530
  .L529:
  call rt_trap_impossible
  .L530:
  .L528:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg:
  mov rax, 8015
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L533:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L534
  lea rax, [rip + rt_zero_ctor]
  jmp .L535
  .L534:
  cmp qword ptr [rbp-40], 1
  jne .L536
  .L534x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  test rax, rax
  je .L538
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L533
  .L538:
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L539:
  jmp .L537
  .L536:
  call rt_trap_impossible
  .L537:
  .L535:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs_lam541
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs_lam541:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rdx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs:
  mov rax, 8016
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L540:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs_lam541_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots_lam543
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots_lam543:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rdx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheDropSlot
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots:
  mov rax, 8017
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L542:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots_lam543_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs:
  mov rax, 8018
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-112], rdx
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheWrittenRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheWrittenRegs:
  mov rax, 8019
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1376
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L544:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 8
  jne .L545
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L546
  .L545:
  cmp rbx, 7
  jne .L547
  .L545x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L548
  .L547:
  cmp rbx, 6
  jne .L549
  .L547x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L550
  .L549:
  cmp rbx, 5
  jne .L551
  .L549x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L552
  .L551:
  cmp rbx, 4
  jne .L553
  .L551x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L554
  .L553:
  cmp rbx, 34
  jne .L555
  .L553x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-248], rdx
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-264], rdx
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-280], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L556
  .L555:
  cmp rbx, 33
  jne .L557
  .L555x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-344], rdx
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-360], rdx
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-376], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L558
  .L557:
  cmp rbx, 29
  jne .L559
  .L557x:
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-440], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L560
  .L559:
  cmp rbx, 31
  jne .L561
  .L559x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-488], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L562
  .L561:
  cmp rbx, 30
  jne .L563
  .L561x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-536], rax
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-552], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L564
  .L563:
  cmp rbx, 32
  jne .L565
  .L563x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-600], rax
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-616], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L566
  .L565:
  cmp rbx, 57
  jne .L567
  .L565x:
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs]
  jmp .L568
  .L567:
  cmp rbx, 40
  jne .L569
  .L567x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs]
  jmp .L570
  .L569:
  cmp rbx, 39
  jne .L571
  .L569x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_callerSavedRegs]
  jmp .L572
  .L571:
  cmp rbx, 44
  jne .L573
  .L571x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rax, [rdx+16]
  mov rax, [rbp-672]
  mov qword ptr [rbp-688], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L574
  .L573:
  cmp rbx, 54
  jne .L575
  .L573x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rdx+16]
  mov rax, [rbp-712]
  mov qword ptr [rbp-728], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L576
  .L575:
  cmp rbx, 13
  jne .L577
  .L575x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+16]
  mov rax, [rbp-752]
  mov qword ptr [rbp-768], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L578
  .L577:
  cmp rbx, 53
  jne .L579
  .L577x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L580
  .L579:
  cmp rbx, 59
  jne .L581
  .L579x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L582
  .L581:
  cmp rbx, 28
  jne .L583
  .L581x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L584
  .L583:
  cmp rbx, 27
  jne .L585
  .L583x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L586
  .L585:
  cmp rbx, 25
  jne .L587
  .L585x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-936], rax
  mov rax, [rdx+24]
  mov rax, [rbp-936]
  mov qword ptr [rbp-952], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L588
  .L587:
  cmp rbx, 23
  jne .L589
  .L587x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rax, [rdx+24]
  mov rax, [rbp-984]
  mov qword ptr [rbp-1000], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L590
  .L589:
  cmp rbx, 22
  jne .L591
  .L589x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L592
  .L591:
  cmp rbx, 21
  jne .L593
  .L591x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1096], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L594
  .L593:
  cmp rbx, 19
  jne .L595
  .L593x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rax, [rdx+16]
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L596
  .L595:
  cmp rbx, 20
  jne .L597
  .L595x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1160], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L598
  .L597:
  cmp rbx, 18
  jne .L599
  .L597x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L600
  .L599:
  cmp rbx, 17
  jne .L601
  .L599x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1232], rax
  mov rax, [rdx+16]
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L602
  .L601:
  cmp rbx, 1
  jne .L603
  .L601x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rax, [rdx+16]
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1288], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L604
  .L603:
  test rbx, rbx
  jne .L605
  .L603x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1312], rax
  mov rax, [rdx+16]
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  cmp qword ptr [rbp-1336], 0
  jne .L607
  mov rdx, [rbp-1328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L608
  .L607:
  lea rax, [rip + rt_zero_ctor]
  .L608:
  jmp .L606
  .L605:
  lea rax, [rip + rt_zero_ctor]
  .L606:
  .L604:
  .L602:
  .L600:
  .L598:
  .L596:
  .L594:
  .L592:
  .L590:
  .L588:
  .L586:
  .L584:
  .L582:
  .L580:
  .L578:
  .L576:
  .L574:
  .L572:
  .L570:
  .L568:
  .L566:
  .L564:
  .L562:
  .L560:
  .L558:
  .L556:
  .L554:
  .L552:
  .L550:
  .L548:
  .L546:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff:
  mov rax, 8020
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L609:
  mov rax, [rbp-16]
  test rax, rax
  jge .L610
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L611
  .L610:
  lea rax, [rip + rt_zero_ctor]
  .L611:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheSlotWriteOffs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheSlotWriteOffs:
  mov rax, 8021
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 912
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L612:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 12
  jne .L613
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 2
  jne .L615
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 5
  jne .L617
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L617:
  lea rax, [rip + rt_zero_ctor]
  .L618:
  jmp .L616
  .L615:
  lea rax, [rip + rt_zero_ctor]
  .L616:
  jmp .L614
  .L613:
  cmp rbx, 11
  jne .L619
  .L613x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 2
  jne .L621
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 5
  jne .L623
  mov rdi, [rbp-128]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L623:
  lea rax, [rip + rt_zero_ctor]
  .L624:
  jmp .L622
  .L621:
  lea rax, [rip + rt_zero_ctor]
  .L622:
  jmp .L620
  .L619:
  cmp rbx, 10
  jne .L625
  .L619x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 2
  jne .L627
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-176]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 5
  jne .L629
  mov rdi, [rbp-184]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L629:
  lea rax, [rip + rt_zero_ctor]
  .L630:
  jmp .L628
  .L627:
  lea rax, [rip + rt_zero_ctor]
  .L628:
  jmp .L626
  .L625:
  cmp rbx, 9
  jne .L631
  .L625x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 2
  jne .L633
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 5
  jne .L635
  mov rdi, [rbp-248]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L635:
  lea rax, [rip + rt_zero_ctor]
  .L636:
  jmp .L634
  .L633:
  lea rax, [rip + rt_zero_ctor]
  .L634:
  jmp .L632
  .L631:
  cmp rbx, 8
  jne .L637
  .L631x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+16]
  mov rax, [rbp-272]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 2
  jne .L639
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-304]
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 5
  jne .L641
  mov rdi, [rbp-312]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L641:
  lea rax, [rip + rt_zero_ctor]
  .L642:
  jmp .L640
  .L639:
  lea rax, [rip + rt_zero_ctor]
  .L640:
  jmp .L638
  .L637:
  cmp rbx, 7
  jne .L643
  .L637x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+16]
  mov rax, [rbp-336]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 2
  jne .L645
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-368]
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 5
  jne .L647
  mov rdi, [rbp-376]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L647:
  lea rax, [rip + rt_zero_ctor]
  .L648:
  jmp .L646
  .L645:
  lea rax, [rip + rt_zero_ctor]
  .L646:
  jmp .L644
  .L643:
  cmp rbx, 6
  jne .L649
  .L643x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+16]
  mov rax, [rbp-400]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 2
  jne .L651
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-432]
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 5
  jne .L653
  mov rdi, [rbp-440]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L653:
  lea rax, [rip + rt_zero_ctor]
  .L654:
  jmp .L652
  .L651:
  lea rax, [rip + rt_zero_ctor]
  .L652:
  jmp .L650
  .L649:
  cmp rbx, 5
  jne .L655
  .L649x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rdx+16]
  mov rax, [rbp-464]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 2
  jne .L657
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-496]
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 5
  jne .L659
  mov rdi, [rbp-504]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L659:
  lea rax, [rip + rt_zero_ctor]
  .L660:
  jmp .L658
  .L657:
  lea rax, [rip + rt_zero_ctor]
  .L658:
  jmp .L656
  .L655:
  cmp rbx, 4
  jne .L661
  .L655x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+16]
  mov rax, [rbp-528]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 2
  jne .L663
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-560]
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  cmp qword ptr [rbp-584], 5
  jne .L665
  mov rdi, [rbp-568]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L665:
  lea rax, [rip + rt_zero_ctor]
  .L666:
  jmp .L664
  .L663:
  lea rax, [rip + rt_zero_ctor]
  .L664:
  jmp .L662
  .L661:
  cmp rbx, 42
  jne .L667
  .L661x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rdx+16]
  mov rax, [rbp-592]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 2
  jne .L669
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-624]
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 5
  jne .L671
  mov rdi, [rbp-632]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L671:
  lea rax, [rip + rt_zero_ctor]
  .L672:
  jmp .L670
  .L669:
  lea rax, [rip + rt_zero_ctor]
  .L670:
  jmp .L668
  .L667:
  cmp rbx, 16
  jne .L673
  .L667x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, [rdx+16]
  mov rax, [rbp-656]
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 2
  jne .L675
  mov rdx, [rbp-672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-688]
  mov rax, [rdx]
  mov qword ptr [rbp-712], rax
  cmp qword ptr [rbp-712], 5
  jne .L677
  mov rdi, [rbp-696]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L677:
  lea rax, [rip + rt_zero_ctor]
  .L678:
  jmp .L676
  .L675:
  lea rax, [rip + rt_zero_ctor]
  .L676:
  jmp .L674
  .L673:
  cmp rbx, 15
  jne .L679
  .L673x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rax, [rdx+16]
  mov rax, [rbp-720]
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  cmp qword ptr [rbp-744], 2
  jne .L681
  mov rdx, [rbp-736]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-752]
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 5
  jne .L683
  mov rdi, [rbp-760]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L683:
  lea rax, [rip + rt_zero_ctor]
  .L684:
  jmp .L682
  .L681:
  lea rax, [rip + rt_zero_ctor]
  .L682:
  jmp .L680
  .L679:
  cmp rbx, 2
  jne .L685
  .L679x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rax, [rdx+16]
  mov rax, [rbp-784]
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 2
  jne .L687
  mov rdx, [rbp-800]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-816]
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  cmp qword ptr [rbp-840], 5
  jne .L689
  mov rdi, [rbp-824]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L689:
  lea rax, [rip + rt_zero_ctor]
  .L690:
  jmp .L688
  .L687:
  lea rax, [rip + rt_zero_ctor]
  .L688:
  jmp .L686
  .L685:
  test rbx, rbx
  jne .L691
  .L685x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-848], rax
  mov rax, [rdx+16]
  mov rax, [rbp-848]
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 2
  jne .L693
  mov rdx, [rbp-864]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-880]
  mov rax, [rdx]
  mov qword ptr [rbp-904], rax
  cmp qword ptr [rbp-904], 5
  jne .L695
  mov rdi, [rbp-888]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_negSlotOff
  .L695:
  lea rax, [rip + rt_zero_ctor]
  .L696:
  jmp .L694
  .L693:
  lea rax, [rip + rt_zero_ctor]
  .L694:
  jmp .L692
  .L691:
  lea rax, [rip + rt_zero_ctor]
  .L692:
  .L686:
  .L680:
  .L674:
  .L668:
  .L662:
  .L656:
  .L650:
  .L644:
  .L638:
  .L632:
  .L626:
  .L620:
  .L614:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary:
  mov rax, 8022
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L697:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 61
  jne .L698
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L699
  .L698:
  cmp rbx, 56
  jne .L700
  .L698x:
  mov rax, 1
  jmp .L701
  .L700:
  cmp rbx, 62
  jne .L702
  .L700x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L703
  .L702:
  cmp rbx, 37
  jne .L704
  .L702x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L705
  .L704:
  cmp rbx, 36
  jne .L706
  .L704x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L707
  .L706:
  cmp rbx, 35
  jne .L708
  .L706x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L709
  .L708:
  mov rax, 0
  .L709:
  .L707:
  .L705:
  .L703:
  .L701:
  .L699:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter:
  mov rax, 8023
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L710:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheSlotWriteOffs
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheWrittenRegs
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillRegs
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillSlots
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheStep
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheStep:
  mov rax, 8024
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1472
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L711:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L712
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 2
  jne .L714
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov r12, [rdx+16]
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 5
  jne .L716
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L718
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  test r12, r12
  jge .L720
  mov qword ptr [rbp-136], r12
  mov qword ptr [rbp-144], rax
  mov rdi, r12
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheDropSlot
  mov qword ptr [rbp-152], rax
  mov rdi, r12
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cachePut
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-176], rdx
  mov qword ptr [rbp-184], r12
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], r12
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-128]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L721
  .L720:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-296], rdx
  mov qword ptr [rbp-304], r12
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], r12
  mov qword ptr [rbp-320], rdx
  mov rax, [rbp-128]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L721:
  jmp .L719
  .L718:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
  test rax, rax
  je .L722
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L723
  .L722:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L723:
  .L719:
  jmp .L717
  .L716:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
  test rax, rax
  je .L724
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L725
  .L724:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-584]
  mov qword ptr [rdx], rax
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L725:
  .L717:
  jmp .L715
  .L714:
  cmp qword ptr [rbp-72], 0
  jne .L726
  .L714x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 2
  jne .L728
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rbx, [rdx+16]
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 5
  jne .L730
  test rbx, rbx
  jge .L732
  mov rdi, [rbp-592]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheableReg
  jmp .L733
  .L732:
  mov rax, 0
  .L733:
  test rax, rax
  je .L734
  .L733x:
  mov rdi, rbx
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheLookup
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 1
  jne .L736
  mov rdx, [rbp-648]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  test rax, rax
  je .L738
  mov rax, [rbp-16]
  mov qword ptr [rbp-672], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L739
  .L738:
  mov qword ptr [rbp-696], rbx
  mov rax, [rbp-592]
  mov qword ptr [rbp-704], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg
  mov qword ptr [rbp-712], rax
  mov rdi, rbx
  mov rsi, [rbp-704]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cachePut
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-744], rdx
  mov rax, [rbp-664]
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-816]
  mov qword ptr [rdx], rax
  mov rax, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L739:
  jmp .L737
  .L736:
  cmp qword ptr [rbp-656], 0
  jne .L740
  .L736x:
  mov qword ptr [rbp-824], rbx
  mov rax, [rbp-592]
  mov qword ptr [rbp-832], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg
  mov qword ptr [rbp-840], rax
  mov rdi, rbx
  mov rsi, [rbp-832]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cachePut
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-888], rdx
  mov qword ptr [rbp-896], rbx
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov qword ptr [rbp-912], rdx
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-928], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-960]
  mov qword ptr [rdx], rax
  mov rax, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L741
  .L740:
  call rt_trap_impossible
  .L741:
  .L737:
  jmp .L735
  .L734:
  mov rdi, [rbp-592]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheKillReg
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1008], rdx
  mov qword ptr [rbp-1016], rbx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L735:
  jmp .L731
  .L730:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
  test rax, rax
  je .L742
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1096], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L743
  .L742:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L743:
  .L731:
  jmp .L729
  .L728:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
  test rax, rax
  je .L744
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L745
  .L744:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1240], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1232]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L745:
  .L729:
  jmp .L727
  .L726:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
  test rax, rax
  je .L746
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1288], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L747
  .L746:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1360], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1328]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L747:
  .L727:
  .L715:
  jmp .L713
  .L712:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheBoundary
  test rax, rax
  je .L748
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1384], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1408], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L749
  .L748:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheAfter
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1432], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1424]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L749:
  .L713:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheGo:
  mov rax, 8025
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L750:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L751
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheStep
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheGo
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L751:
  cmp qword ptr [rbp-40], 0
  jne .L753
  .L751x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L754
  .L753:
  call rt_trap_impossible
  .L754:
  .L752:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrTakesFrameAddr
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrTakesFrameAddr:
  mov rax, 8026
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L755:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 21
  jne .L756
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  .L756:
  cmp qword ptr [rbp-32], 20
  jne .L758
  .L756x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_sameKey
  .L758:
  mov rax, 0
  .L759:
  .L757:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken_lam761
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken_lam761:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rdx
  test rsi, rsi
  je .L762
  mov rax, 1
  jmp .L763
  .L762:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrTakesFrameAddr
  .L763:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken:
  mov rax, 8027
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L760:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken_lam761_2]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheSlotLoads
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheSlotLoads:
  mov rax, 8028
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L764:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_frameAddressTaken
  test rax, rax
  je .L765
  mov rax, [rbp-16]
  jmp .L766
  .L765:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_cacheGo
  .L766:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isSetccTarget
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isSetccTarget:
  mov rax, 8029
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L767:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isPromotedReg
  test rax, rax
  je .L768
  mov rax, 1
  jmp .L769x
  .L768:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isArgReg
  .L769:
  test rax, rax
  je .L770
  .L769x:
  mov rax, 1
  jmp .L771x
  .L770:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L771:
  test rax, rax
  je .L772
  .L771x:
  mov rax, 1
  jmp .L773
  .L772:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L773:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_setccRaxDead
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_setccRaxDead:
  mov rax, 8030
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  .L774:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L775
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 23
  jne .L777
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L779
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L781
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L783
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L785
  mov rax, 1
  jmp .L786
  .L785:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L787
  mov rax, 0
  jmp .L788
  .L787:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L789
  mov rax, 1
  jmp .L790
  .L789:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  test rax, rax
  je .L791
  mov rax, 1
  jmp .L792
  .L791:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L774
  .L792:
  .L790:
  .L788:
  .L786:
  jmp .L784
  .L783:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L793
  mov rax, 0
  jmp .L794
  .L793:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L795
  mov rax, 1
  jmp .L796
  .L795:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  test rax, rax
  je .L797
  mov rax, 1
  jmp .L798
  .L797:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L774
  .L798:
  .L796:
  .L794:
  .L784:
  jmp .L782
  .L781:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L799
  mov rax, 0
  jmp .L800
  .L799:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L801
  mov rax, 1
  jmp .L802
  .L801:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  test rax, rax
  je .L803
  mov rax, 1
  jmp .L804
  .L803:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L774
  .L804:
  .L802:
  .L800:
  .L782:
  jmp .L780
  .L779:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L805
  mov rax, 0
  jmp .L806
  .L805:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L807
  mov rax, 1
  jmp .L808
  .L807:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  test rax, rax
  je .L809
  mov rax, 1
  jmp .L810
  .L809:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L774
  .L810:
  .L808:
  .L806:
  .L780:
  jmp .L778
  .L777:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L811
  mov rax, 0
  jmp .L812
  .L811:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L813
  mov rax, 1
  jmp .L814
  .L813:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockBoundary
  test rax, rax
  je .L815
  mov rax, 1
  jmp .L816
  .L815:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L774
  .L816:
  .L814:
  .L812:
  .L778:
  jmp .L776
  .L775:
  cmp qword ptr [rbp-32], 0
  jne .L817
  .L775x:
  mov rax, 1
  jmp .L818
  .L817:
  call rt_trap_impossible
  .L818:
  .L776:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass:
  mov rax, 8031
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 1024
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  .L819:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L820
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 23
  jne .L822
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call rt_str_eq
  test rax, rax
  je .L824
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L826
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L828
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L830
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 24
  jne .L832
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L834
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 27
  jne .L836
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-248], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L838
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L840
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L842
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 0
  jne .L844
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 0
  jne .L846
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 0
  jne .L848
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L850
  mov rdi, [rbp-376]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isSetccTarget
  jmp .L851
  .L850:
  mov rax, 0
  .L851:
  test rax, rax
  je .L852
  .L851x:
  mov rdi, [rbp-376]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-440], rax
  mov rdi, rax
  mov qword ptr [rbp-440], 0
  call vuna_Core_x46_not
  jmp .L853
  .L852:
  mov rax, 0
  .L853:
  test rax, rax
  je .L854
  .L853x:
  mov rdi, [rbp-376]
  mov rsi, [rbp-208]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  mov qword ptr [rbp-448], 0
  call vuna_Core_x46_not
  jmp .L855
  .L854:
  mov rax, 0
  .L855:
  test rax, rax
  je .L856
  .L855x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Core_x46_not
  jmp .L857
  .L856:
  mov rax, 0
  .L857:
  test rax, rax
  je .L858
  .L857x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Core_x46_not
  jmp .L859
  .L858:
  mov rax, 0
  .L859:
  test rax, rax
  je .L860
  .L859x:
  mov rdi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_setccRaxDead
  jmp .L861
  .L860:
  mov rax, 0
  .L861:
  test rax, rax
  je .L862
  .L861x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-512], rax
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  jmp .L863
  .L862:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L863:
  jmp .L849
  .L848:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L849:
  jmp .L847
  .L846:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L847:
  jmp .L845
  .L844:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L845:
  jmp .L843
  .L842:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L843:
  jmp .L841
  .L840:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L841:
  jmp .L839
  .L838:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L839:
  jmp .L837
  .L836:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L837:
  jmp .L835
  .L834:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L835:
  jmp .L833
  .L832:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L833:
  jmp .L831
  .L830:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L831:
  jmp .L829
  .L828:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L829:
  jmp .L827
  .L826:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L827:
  jmp .L825
  .L824:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L825:
  jmp .L823
  .L822:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L823:
  jmp .L821
  .L820:
  cmp qword ptr [rbp-32], 0
  jne .L864
  .L820x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L865
  .L864:
  call rt_trap_impossible
  .L865:
  .L821:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstLabelGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstLabelGo:
  mov rax, 8032
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L866:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L867
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 35
  jne .L869
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L870
  .L869:
  add rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L866
  .L870:
  jmp .L868
  .L867:
  cmp qword ptr [rbp-40], 0
  jne .L871
  .L867x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L872
  .L871:
  call rt_trap_impossible
  .L872:
  .L868:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstLabelIndex
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstLabelIndex:
  mov rax, 8033
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L873:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstLabelGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isHoistReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isHoistReg:
  mov rax, 8034
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L874:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L875
  mov rax, 1
  jmp .L876x
  .L875:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L876:
  test rax, rax
  je .L877
  .L876x:
  mov rax, 1
  jmp .L878x
  .L877:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L878:
  test rax, rax
  je .L879
  .L878x:
  mov rax, 1
  jmp .L880
  .L879:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L880:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_needsImm64
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_needsImm64:
  mov rax, 8035
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L881:
  cmp rdi, 2147483647
  jle .L882
  .L881x:
  mov rax, 1
  jmp .L883x
  .L882:
  xor rax, rax
  cmp rdi, -2147483648
  setl al
  .L883:
  test rax, rax
  je .L884
  .L883x:
  xor rax, rax
  mov r11, rdi
  mov r10, 4294967295
  cmp r11, r10
  setne al
  jmp .L885
  .L884:
  mov rax, 0
  .L885:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countWrites
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countWrites:
  mov rax, 8036
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L886:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L887
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L889
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countWrites
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L889:
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countWrites
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L887:
  cmp qword ptr [rbp-40], 0
  jne .L891
  .L887x:
  mov rax, 0
  jmp .L892
  .L891:
  call rt_trap_impossible
  .L892:
  .L888:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstReadGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstReadGo:
  mov rax, 8037
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L893:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L894
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L896
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L897
  .L896:
  add rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L893
  .L897:
  jmp .L895
  .L894:
  cmp qword ptr [rbp-48], 0
  jne .L898
  .L894x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L899
  .L898:
  call rt_trap_impossible
  .L899:
  .L895:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstReadIndex
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstReadIndex:
  mov rax, 8038
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L900:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstReadGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableAt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableAt:
  mov rax, 8039
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L901:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L902
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L904
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L906
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isHoistReg
  test rax, rax
  je .L908
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_needsImm64
  jmp .L909
  .L908:
  mov rax, 0
  .L909:
  test rax, rax
  je .L910
  .L909x:
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countWrites
  mov qword ptr [rbp-120], rax
  mov rax, 1
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_eq_int
  jmp .L911
  .L910:
  mov rax, 0
  .L911:
  test rax, rax
  je .L912
  .L911x:
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstReadIndex
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L914
  mov rax, 1
  jmp .L915
  .L914:
  cmp qword ptr [rbp-144], 1
  jne .L916
  .L914x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  xor rax, rax
  mov r11, [rbp-152]
  mov r10, [rbp-16]
  cmp r11, r10
  setg al
  jmp .L917
  .L916:
  call rt_trap_impossible
  .L917:
  .L915:
  jmp .L913
  .L912:
  mov rax, 0
  .L913:
  jmp .L907
  .L906:
  mov rax, 0
  .L907:
  jmp .L905
  .L904:
  mov rax, 0
  .L905:
  jmp .L903
  .L902:
  mov rax, 0
  .L903:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrsGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrsGo:
  mov rax, 8040
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L918:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L919
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrsGo
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L920
  .L919:
  cmp qword ptr [rbp-40], 0
  jne .L921
  .L919x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L922
  .L921:
  call rt_trap_impossible
  .L922:
  .L920:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs:
  mov rax, 8041
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L923:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrsGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableConsts_lam925
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableConsts_lam925:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableAt
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableConsts
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableConsts:
  mov rax, 8042
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L924:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableConsts_lam925]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIndex
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIndex:
  mov rax, 8043
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L926:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L927
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L929
  mov rax, 1
  jmp .L930
  .L929:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L926
  .L930:
  jmp .L928
  .L927:
  cmp qword ptr [rbp-40], 0
  jne .L931
  .L927x:
  mov rax, 0
  jmp .L932
  .L931:
  call rt_trap_impossible
  .L932:
  .L928:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertAt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertAt:
  mov rax, 8044
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L933:
  mov rax, [rbp-16]
  test rax, rax
  jg .L934
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L934:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L936
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L937
  .L936:
  cmp qword ptr [rbp-48], 1
  jne .L938
  .L936x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertAt
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L939
  .L938:
  call rt_trap_impossible
  .L939:
  .L937:
  .L935:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff:
  mov rax, 8045
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L940:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L941
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rbx, [rdx+16]
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 5
  jne .L943
  test rbx, rbx
  jle .L945
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-88], rdx
  mov rax, rbx
  mov r11, [rbp-16]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L946
  .L945:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-120], rdx
  mov qword ptr [rbp-128], rbx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, rdx
  .L946:
  jmp .L944
  .L943:
  mov rax, [rbp-24]
  .L944:
  jmp .L942
  .L941:
  mov rax, [rbp-24]
  .L942:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff:
  mov rax, 8046
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L947:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 25
  jne .L948
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, rbx
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L949
  .L948:
  cmp r12, 23
  jne .L950
  .L948x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L951
  .L950:
  cmp r12, 22
  jne .L952
  .L950x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, rbx
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L953
  .L952:
  cmp r12, 24
  jne .L954
  .L952x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdi, rbx
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, [rbp-208]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L955
  .L954:
  test r12, r12
  jne .L956
  .L954x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, [rbp-240]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftOperandOff
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L957
  .L956:
  mov rax, [rbp-24]
  .L957:
  .L955:
  .L953:
  .L951:
  .L949:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets:
  mov rax, 8047
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L958:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftInstrOff_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L959
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L960
  .L959:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L960:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L961
  mov rsi, [rbp-48]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L961:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L962:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScalarCls
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScalarCls:
  mov rax, 8048
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L963:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L964
  mov rax, 1
  jmp .L965
  .L964:
  mov rax, 0
  .L965:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr:
  mov rax, 8049
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L966:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L967
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call rt_str_eq
  test rax, rax
  je .L969
  mov rax, 1
  jmp .L970
  .L969:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L966
  .L970:
  jmp .L968
  .L967:
  cmp qword ptr [rbp-40], 0
  jne .L971
  .L967x:
  mov rax, 0
  jmp .L972
  .L971:
  call rt_trap_impossible
  .L972:
  .L968:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addBack
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addBack:
  mov rax, 8050
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L973:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  test rax, rax
  je .L974
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L975
  .L974:
  mov rax, 0
  .L975:
  test rax, rax
  je .L976
  .L975x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L977
  .L976:
  mov rax, [rbp-32]
  .L977:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backTargetsGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backTargetsGo:
  mov rax, 8051
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L978:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L979
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 35
  jne .L981
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L978
  .L981:
  cmp qword ptr [rbp-80], 36
  jne .L983
  .L981x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addBack
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-16], rax
  jmp .L978
  .L983:
  cmp qword ptr [rbp-80], 38
  jne .L985
  .L983x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addBack
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-16], rax
  jmp .L978
  .L985:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L978
  .L979:
  cmp qword ptr [rbp-48], 0
  jne .L987
  .L979x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L988
  .L987:
  call rt_trap_impossible
  .L988:
  .L980:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backTargetsOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backTargetsOf:
  mov rax, 8052
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L989:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backTargetsGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts_lam997
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts_lam997:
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
  jmp rt_gt_int
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts_lam1000
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts_lam1000:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIndex
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts:
  mov rax, 8053
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L990:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backTargetsOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L991
  mov rax, [rbp-16]
  jmp .L992
  .L991:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_firstLabelIndex
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L993
  mov rax, [rbp-16]
  jmp .L994
  .L993:
  cmp qword ptr [rbp-64], 1
  jne .L995
  .L993x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts_lam997]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistableConsts
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L998
  mov rax, [rbp-16]
  jmp .L999
  .L998:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts_lam1000]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertAt
  .L999:
  jmp .L996
  .L995:
  call rt_trap_impossible
  .L996:
  .L994:
  .L992:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList:
  mov rax, 8054
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1001:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1002
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L1004
  mov rax, 1
  jmp .L1005
  .L1004:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1001
  .L1005:
  jmp .L1003
  .L1002:
  cmp qword ptr [rbp-40], 0
  jne .L1006
  .L1002x:
  mov rax, 0
  jmp .L1007
  .L1006:
  call rt_trap_impossible
  .L1007:
  .L1003:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_argBindGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_argBindGo:
  mov rax, 8055
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1008:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1009
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1011
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 2
  jne .L1013
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 5
  jne .L1015
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L1017
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  test rax, rax
  je .L1019
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isArgReg
  jmp .L1020
  .L1019:
  mov rax, 0
  .L1020:
  test rax, rax
  je .L1021
  .L1020x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1021:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1017:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1018:
  jmp .L1016
  .L1015:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1016:
  jmp .L1014
  .L1013:
  cmp qword ptr [rbp-112], 0
  jne .L1023
  .L1013x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1025
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L1027
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L1029
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L1031
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 2
  jne .L1033
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-352]
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 5
  jne .L1035
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 0
  jne .L1037
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 0
  jne .L1039
  mov rdi, [rbp-264]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isArgReg
  test rax, rax
  je .L1041
  mov rdi, [rbp-360]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  jmp .L1042
  .L1041:
  mov rax, 0
  .L1042:
  test rax, rax
  je .L1043
  .L1042x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-448], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1043:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1039:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1040:
  jmp .L1038
  .L1037:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1038:
  jmp .L1036
  .L1035:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1036:
  jmp .L1034
  .L1033:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1034:
  jmp .L1032
  .L1031:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1032:
  jmp .L1030
  .L1029:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1030:
  jmp .L1028
  .L1027:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1028:
  jmp .L1026
  .L1025:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1026:
  jmp .L1024
  .L1023:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1024:
  .L1014:
  jmp .L1012
  .L1011:
  cmp qword ptr [rbp-80], 35
  jne .L1045
  .L1011x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L1045:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1008
  .L1012:
  jmp .L1010
  .L1009:
  cmp qword ptr [rbp-48], 0
  jne .L1047
  .L1009x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L1047:
  call rt_trap_impossible
  .L1048:
  .L1010:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_argBindReps
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_argBindReps:
  mov rax, 8056
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1049:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_argBindGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotAccessCount_lam1051
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotAccessCount_lam1051:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotAccessCount
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotAccessCount:
  mov rax, 8057
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1050:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotAccessCount_lam1051]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_accessesSlot
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_accessesSlot:
  mov rax, 8058
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1052:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_instrSlotOffs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_findSlotLoad
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_findSlotLoad:
  mov rax, 8059
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1053:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1054
  lea rax, [rip + rt_zero_ctor]
  jmp .L1055
  .L1054:
  cmp qword ptr [rbp-40], 1
  jne .L1056
  .L1054x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_accessesSlot
  test rax, rax
  je .L1058
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1060
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L1062
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 2
  jne .L1064
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 5
  jne .L1066
  mov rax, [rbp-144]
  cmp rax, rbx
  jne .L1068
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L1069
  .L1068:
  lea rax, [rip + rt_zero_ctor]
  .L1069:
  jmp .L1067
  .L1066:
  lea rax, [rip + rt_zero_ctor]
  .L1067:
  jmp .L1065
  .L1064:
  lea rax, [rip + rt_zero_ctor]
  .L1065:
  jmp .L1063
  .L1062:
  lea rax, [rip + rt_zero_ctor]
  .L1063:
  jmp .L1061
  .L1060:
  lea rax, [rip + rt_zero_ctor]
  .L1061:
  jmp .L1059
  .L1058:
  mov rdi, rbx
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_findSlotLoad
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1070
  lea rax, [rip + rt_zero_ctor]
  jmp .L1071
  .L1070:
  cmp qword ptr [rbp-232], 1
  jne .L1072
  .L1070x:
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L1073
  .L1072:
  call rt_trap_impossible
  .L1073:
  .L1071:
  .L1059:
  jmp .L1057
  .L1056:
  call rt_trap_impossible
  .L1057:
  .L1055:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce:
  mov rax, 8060
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1074:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1075
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1077
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 2
  jne .L1079
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-112], 0
  mov r12, [rdx+16]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 5
  jne .L1081
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1083
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  test r12, r12
  jge .L1085
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isPromotedReg
  jmp .L1086
  .L1085:
  mov rax, 0
  .L1086:
  test rax, rax
  je .L1087
  .L1086x:
  mov rdi, r12
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotAccessCount
  mov qword ptr [rbp-184], rax
  mov rax, 2
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L1088
  .L1087:
  mov rax, 0
  .L1088:
  test rax, rax
  je .L1089
  .L1088x:
  mov rdi, r12
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_findSlotLoad
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L1091
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1091:
  cmp qword ptr [rbp-216], 1
  jne .L1093
  .L1091x:
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-288]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween
  test rax, rax
  je .L1095
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-288]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  mov qword ptr [rbp-320], 0
  call rt_nat_to_int
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_add
  mov r13, rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-384], r13
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rcx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r8, rax
  mov r9, r13
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickSpillTmp
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L1097
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rdi, r12
  mov rsi, [rbp-408]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_replaceSlotLoad
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-504], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, r13
  mov r13, 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L1098
  .L1097:
  cmp qword ptr [rbp-400], 0
  jne .L1099
  .L1097x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-568], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rcx, rax
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1099:
  call rt_trap_impossible
  .L1100:
  .L1098:
  jmp .L1096
  .L1095:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-624]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rcx, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1096:
  jmp .L1094
  .L1093:
  call rt_trap_impossible
  .L1094:
  .L1092:
  jmp .L1090
  .L1089:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-672]
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rcx, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1090:
  jmp .L1084
  .L1083:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-712], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-720]
  mov rsi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rcx, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1084:
  jmp .L1082
  .L1081:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-760], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-768]
  mov rsi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rcx, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1082:
  jmp .L1080
  .L1079:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rcx, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1080:
  jmp .L1078
  .L1077:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-856], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-864]
  mov rsi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rcx, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotLift
  .L1078:
  jmp .L1076
  .L1075:
  cmp qword ptr [rbp-56], 0
  jne .L1101
  .L1075x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1102
  .L1101:
  call rt_trap_impossible
  .L1102:
  .L1076:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotFuel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotFuel:
  mov rax, 8061
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1103:
  test rbx, rbx
  jg .L1104
  .L1103x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1105
  .L1104:
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rdx
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotOnce
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1106
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1107
  .L1106:
  cmp qword ptr [rbp-48], 1
  jne .L1108
  .L1106x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  jmp .L1103
  .L1108:
  call rt_trap_impossible
  .L1109:
  .L1107:
  .L1105:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotRoundTrips
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotRoundTrips:
  mov rax, 8062
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1110:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSlotFuel
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_filterInts
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_filterInts:
  mov rax, 8063
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1111:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1112
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  test rax, rax
  je .L1114
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1111
  .L1114:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_filterInts
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1115:
  jmp .L1113
  .L1112:
  cmp qword ptr [rbp-40], 0
  jne .L1116
  .L1112x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1117
  .L1116:
  call rt_trap_impossible
  .L1117:
  .L1113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn_lam1119
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn_lam1119:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  test rax, rax
  je .L1120
  mov rax, 1
  jmp .L1121
  .L1120:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  .L1121:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn:
  mov rax, 8064
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1118:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn_lam1119]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll_lam1123
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll_lam1123:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  test rax, rax
  je .L1124
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1125
  .L1124:
  mov rax, 0
  .L1125:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll:
  mov rax, 8065
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1122:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasRepMov
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll_lam1123]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-56], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_argBindReps
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgReps_lam1127
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgReps_lam1127:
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgReps
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgReps:
  mov rax, 8066
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1126:
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgReps_lam1127]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1129
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1129:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeSlotOff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1130
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1130:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScalarCls
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1133
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1133:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L1134
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoreOf
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightPromoteMin]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_ge_int
  jmp .L1135
  .L1134:
  mov rax, 0
  .L1135:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1136
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1136:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1139
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1139:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1140
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L1141
  .L1140:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L1141:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_mapValueOperands
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1146
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1146:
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  test rax, rax
  je .L1147
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIntList
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1148
  .L1147:
  mov rax, 0
  .L1148:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1149
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1149:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesRegIn
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1152
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1152:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_substOperand_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1153
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L1154
  .L1153:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L1154:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_mapValueOperands
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops:
  mov rax, 8067
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 928
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1128:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1129_1]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1130_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_frameReused
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L1131
  mov rdi, [rbp-64]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgRepsAll
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1133]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-160], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxPromoted]
  mov rsi, rax
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_filterInts
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxExtraPromoted]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1136]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_extraPromotableRegs]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_take
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs]
  call vuna_Base_x46_Data_x46_List_x46_zip
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-224]
  call vuna_Base_x46_Data_x46_List_x46_zip
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-168]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs]
  call vuna_Base_x46_Data_x46_List_x46_zip
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-328], rax
  mov rax, 8
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call rt_nat_mul
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_odd
  test rax, rax
  je .L1137
  mov rax, 8
  jmp .L1138
  .L1137:
  mov rax, 0
  .L1138:
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1139]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  test rax, rax
  jne .L1142
  mov rax, [rbp-424]
  jmp .L1143
  .L1142:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets_1]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1144
  mov rsi, [rbp-440]
  mov rdx, [rbp-448]
  mov rdi, [rbp-432]
  mov r11, [rdi]
  call r11
  jmp .L1145
  .L1144:
  mov rax, [rbp-448]
  push rax
  mov rax, [rbp-440]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-432]
  call rt_apply
  add rsp, 16
  .L1145:
  .L1143:
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainPass
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1132
  .L1131:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Live_x46_loopCarriedSlots
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_identityArgReps
  mov qword ptr [rbp-512], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_slotScoresOf
  mov qword ptr [rbp-544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1146]
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-560], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-576], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxPromoted]
  mov rsi, rax
  mov rdx, [rbp-544]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop
  mov qword ptr [rbp-584], rax
  mov rdi, rax
  mov rsi, [rbp-576]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_filterInts
  mov qword ptr [rbp-592], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_maxExtraPromoted]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1149]
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-616], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_extraPromotableRegs]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_take
  mov qword ptr [rbp-640], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-648], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-664]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_pickTop
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-584]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs]
  call vuna_Base_x46_Data_x46_List_x46_zip
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-640]
  call vuna_Base_x46_Data_x46_List_x46_zip
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-688]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-720], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-584]
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_promotableRegs]
  call vuna_Base_x46_Data_x46_List_x46_zip
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-744], rax
  mov rax, 8
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-744]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  call rt_nat_mul
  mov qword ptr [rbp-768], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-744]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-784], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-792], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_odd
  test rax, rax
  je .L1150
  mov rax, 8
  jmp .L1151
  .L1150:
  mov rax, 0
  .L1151:
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-776]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_promoteLoops_lam1152]
  mov rdx, [rbp-816]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-808]
  test rax, rax
  jne .L1155
  mov rax, [rbp-840]
  jmp .L1156
  .L1155:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_shiftPositiveOffsets_1]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-848]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1157
  mov rsi, [rbp-856]
  mov rdx, [rbp-864]
  mov rdi, [rbp-848]
  mov r11, [rdi]
  call r11
  jmp .L1158
  .L1157:
  mov rax, [rbp-864]
  push rax
  mov rax, [rbp-856]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-848]
  call rt_apply
  add rsp, 16
  .L1158:
  .L1156:
  mov qword ptr [rbp-872], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts
  mov qword ptr [rbp-880], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetSetccPass
  mov qword ptr [rbp-888], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_scratchFoldPass
  mov qword ptr [rbp-896], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_raxChainPass
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-744]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_restoreTailJumps
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-928]
  mov qword ptr [rdx], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispAt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispAt:
  mov rax, 8068
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1159:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1160
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 24
  jne .L1162
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1164
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L1166
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1168
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 38
  jne .L1170
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1172
  mov rax, [rbp-160]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L1174
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 19
  jne .L1176
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L1178
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+16]
  mov rax, [rbp-296]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 62
  jne .L1180
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 4
  jne .L1182
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+24]
  cmp rax, 8
  jne .L1184
  mov rdi, [rbp-264]
  mov rsi, [rbp-352]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1186
  mov rdi, [rbp-104]
  mov rsi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L1187
  .L1186:
  mov rax, 0
  .L1187:
  test rax, rax
  je .L1188
  .L1187x:
  mov rax, [rbp-104]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-400], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1189
  .L1188:
  lea rax, [rip + rt_zero_ctor]
  .L1189:
  jmp .L1185
  .L1184:
  lea rax, [rip + rt_zero_ctor]
  .L1185:
  jmp .L1183
  .L1182:
  lea rax, [rip + rt_zero_ctor]
  .L1183:
  jmp .L1181
  .L1180:
  lea rax, [rip + rt_zero_ctor]
  .L1181:
  jmp .L1179
  .L1178:
  lea rax, [rip + rt_zero_ctor]
  .L1179:
  jmp .L1177
  .L1176:
  lea rax, [rip + rt_zero_ctor]
  .L1177:
  jmp .L1175
  .L1174:
  lea rax, [rip + rt_zero_ctor]
  .L1175:
  jmp .L1173
  .L1172:
  lea rax, [rip + rt_zero_ctor]
  .L1173:
  jmp .L1171
  .L1170:
  lea rax, [rip + rt_zero_ctor]
  .L1171:
  jmp .L1169
  .L1168:
  lea rax, [rip + rt_zero_ctor]
  .L1169:
  jmp .L1167
  .L1166:
  lea rax, [rip + rt_zero_ctor]
  .L1167:
  jmp .L1165
  .L1164:
  lea rax, [rip + rt_zero_ctor]
  .L1165:
  jmp .L1163
  .L1162:
  lea rax, [rip + rt_zero_ctor]
  .L1163:
  jmp .L1161
  .L1160:
  lea rax, [rip + rt_zero_ctor]
  .L1161:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectDisps
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectDisps:
  mov rax, 8069
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1190:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1191
  lea rax, [rip + rt_zero_ctor]
  jmp .L1192
  .L1191:
  cmp qword ptr [rbp-32], 1
  jne .L1193
  .L1191x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L1195
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispAt
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1197
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectDisps
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L1198
  .L1197:
  cmp qword ptr [rbp-88], 0
  jne .L1199
  .L1197x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1190
  .L1199:
  call rt_trap_impossible
  .L1200:
  .L1198:
  jmp .L1196
  .L1195:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1190
  .L1196:
  jmp .L1194
  .L1193:
  call rt_trap_impossible
  .L1194:
  .L1192:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_tableArms
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_tableArms:
  mov rax, 8070
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-16], rdi
  .L1201:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1202
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 61
  jne .L1204
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_tableArms
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1206
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+16], rax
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1207
  .L1206:
  cmp qword ptr [rbp-88], 0
  jne .L1208
  .L1206x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1209
  .L1208:
  call rt_trap_impossible
  .L1209:
  .L1207:
  jmp .L1205
  .L1204:
  cmp qword ptr [rbp-64], 63
  jne .L1210
  .L1204x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1201
  .L1210:
  lea rax, [rip + rt_zero_ctor]
  .L1211:
  .L1205:
  jmp .L1203
  .L1202:
  lea rax, [rip + rt_zero_ctor]
  .L1203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectTables
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectTables:
  mov rax, 8071
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1213
  lea rax, [rip + rt_zero_ctor]
  jmp .L1214
  .L1213:
  cmp qword ptr [rbp-32], 1
  jne .L1215
  .L1213x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L1217
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_tableArms
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1219
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectTables
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L1220
  .L1219:
  cmp qword ptr [rbp-88], 0
  jne .L1221
  .L1219x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1212
  .L1221:
  call rt_trap_impossible
  .L1222:
  .L1220:
  jmp .L1218
  .L1217:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1212
  .L1218:
  jmp .L1216
  .L1215:
  call rt_trap_impossible
  .L1216:
  .L1214:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupDisp
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupDisp:
  mov rax, 8072
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1223:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1224
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L1226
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1227
  .L1226:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1223
  .L1227:
  jmp .L1225
  .L1224:
  cmp qword ptr [rbp-40], 0
  jne .L1228
  .L1224x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1229
  .L1228:
  call rt_trap_impossible
  .L1229:
  .L1225:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isDispLabel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isDispLabel:
  mov rax, 8073
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1230:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupDisp
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1231
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1232
  .L1231:
  cmp qword ptr [rbp-40], 0
  jne .L1233
  .L1231x:
  mov rax, 0
  jmp .L1234
  .L1233:
  call rt_trap_impossible
  .L1234:
  .L1232:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard:
  mov rax, 8074
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1235:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1236
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1238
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1239
  .L1238:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1235
  .L1239:
  jmp .L1237
  .L1236:
  cmp qword ptr [rbp-40], 0
  jne .L1240
  .L1236x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1241
  .L1240:
  call rt_trap_impossible
  .L1241:
  .L1237:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTest
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTest:
  mov rax, 8075
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1242:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 24
  jne .L1243
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L1244
  .L1243:
  cmp qword ptr [rbp-32], 26
  jne .L1245
  .L1243x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L1246
  .L1245:
  mov rax, 0
  .L1246:
  .L1244:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectGuards
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectGuards:
  mov rax, 8076
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L1247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1248
  lea rax, [rip + rt_zero_ctor]
  jmp .L1249
  .L1248:
  cmp qword ptr [rbp-32], 1
  jne .L1250
  .L1248x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L1252
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1254
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L1256
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 38
  jne .L1258
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTest
  test rax, rax
  je .L1260
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectGuards
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L1261
  .L1260:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1247
  .L1261:
  jmp .L1259
  .L1258:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1247
  .L1259:
  jmp .L1257
  .L1256:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1247
  .L1257:
  jmp .L1255
  .L1254:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1247
  .L1255:
  jmp .L1253
  .L1252:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1247
  .L1253:
  jmp .L1251
  .L1250:
  call rt_trap_impossible
  .L1251:
  .L1249:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_invertJcc
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_invertJcc:
  mov rax, 8077
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1262:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1263
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1264
  .L1263:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1265
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1266
  .L1265:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1267
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1268
  .L1267:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1269
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1270
  .L1269:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1271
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
  jmp .L1272
  .L1271:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1273
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1274
  .L1273:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1275
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1276
  .L1275:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1277
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1278
  .L1277:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1279
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1280
  .L1279:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1281
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1282
  .L1281:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1283
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1284
  .L1283:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1285
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1286
  .L1285:
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1287
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1288
  .L1287:
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1289
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1290
  .L1289:
  lea rax, [rip + rt_zero_ctor]
  .L1290:
  .L1288:
  .L1286:
  .L1284:
  .L1282:
  .L1280:
  .L1278:
  .L1276:
  .L1274:
  .L1272:
  .L1270:
  .L1268:
  .L1266:
  .L1264:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf:
  mov rax, 8078
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1291:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertFallLabel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertFallLabel:
  mov rax, 8079
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1292:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1293
  lea rax, [rip + rt_zero_ctor]
  jmp .L1294
  .L1293:
  cmp qword ptr [rbp-40], 1
  jne .L1295
  .L1293x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 38
  jne .L1297
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1298
  .L1297:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertFallLabel
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1298:
  jmp .L1296
  .L1295:
  call rt_trap_impossible
  .L1296:
  .L1294:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock:
  mov rax, 8080
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1299:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1300
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 35
  jne .L1302
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1304
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_insertFallLabel
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1305
  .L1304:
  cmp qword ptr [rbp-96], 0
  jne .L1306
  .L1304x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1307
  .L1306:
  call rt_trap_impossible
  .L1307:
  .L1305:
  jmp .L1303
  .L1302:
  mov rax, [rbp-24]
  .L1303:
  jmp .L1301
  .L1300:
  mov rax, [rbp-24]
  .L1301:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitGo:
  mov rax, 8081
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1308:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1309
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1311
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L1311:
  cmp qword ptr [rbp-64], 1
  jne .L1313
  .L1311x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-80]
  mov qword ptr [rbp-32], rax
  jmp .L1308
  .L1313:
  call rt_trap_impossible
  .L1314:
  .L1312:
  jmp .L1310
  .L1309:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1315
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L1315:
  cmp qword ptr [rbp-120], 1
  jne .L1317
  .L1315x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 35
  jne .L1319
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-160]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-32], rax
  jmp .L1308
  .L1319:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-32], rax
  jmp .L1308
  .L1317:
  call rt_trap_impossible
  .L1318:
  .L1316:
  .L1310:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitBlocks
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitBlocks:
  mov rax, 8082
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1321:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasLabelInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasLabelInstrs:
  mov rax, 8083
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L1322:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1323
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L1325
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1326
  .L1325:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1322
  .L1326:
  jmp .L1324
  .L1323:
  cmp qword ptr [rbp-32], 0
  jne .L1327
  .L1323x:
  mov rax, 0
  jmp .L1328
  .L1327:
  call rt_trap_impossible
  .L1328:
  .L1324:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_termAt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_termAt:
  mov rax, 8084
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1329:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasLabelInstrs
  test rax, rax
  je .L1330
  lea rax, [rip + rt_zero_ctor]
  jmp .L1331
  .L1330:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1331:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTermGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTermGo:
  mov rax, 8085
  mov [rip + rt_alloc_owner], rax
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
  .L1332:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1333
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 36
  jne .L1335
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_termAt
  .L1335:
  cmp qword ptr [rbp-72], 37
  jne .L1337
  .L1335x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_termAt
  .L1337:
  cmp qword ptr [rbp-72], 56
  jne .L1339
  .L1337x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_termAt
  .L1339:
  cmp qword ptr [rbp-72], 62
  jne .L1341
  .L1339x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_termAt
  .L1341:
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1332
  .L1333:
  cmp qword ptr [rbp-40], 0
  jne .L1343
  .L1333x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1344
  .L1343:
  call rt_trap_impossible
  .L1344:
  .L1334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTerm
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTerm:
  mov rax, 8086
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1345:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTermGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastWriteTo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastWriteTo:
  mov rax, 8087
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1346:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1347
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastWriteTo
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1349
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1350
  .L1349:
  cmp qword ptr [rbp-96], 0
  jne .L1351
  .L1349x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1353
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L1354
  .L1353:
  lea rax, [rip + rt_zero_ctor]
  .L1354:
  jmp .L1352
  .L1351:
  call rt_trap_impossible
  .L1352:
  .L1350:
  jmp .L1348
  .L1347:
  cmp qword ptr [rbp-40], 0
  jne .L1355
  .L1347x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1356
  .L1355:
  call rt_trap_impossible
  .L1356:
  .L1348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_readsAfterIndex
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_readsAfterIndex:
  mov rax, 8088
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L1357:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1358
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  cmp rax, rbx
  jle .L1360
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  jmp .L1361
  .L1360:
  mov rax, 0
  .L1361:
  test rax, rax
  je .L1362
  .L1361x:
  mov rax, 1
  jmp .L1363
  .L1362:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L1357
  .L1363:
  jmp .L1359
  .L1358:
  cmp qword ptr [rbp-48], 0
  jne .L1364
  .L1358x:
  mov rax, 0
  jmp .L1365
  .L1364:
  call rt_trap_impossible
  .L1365:
  .L1359:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_constAt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_constAt:
  mov rax, 8089
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1366:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastWriteTo
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1367
  lea rax, [rip + rt_zero_ctor]
  jmp .L1368
  .L1367:
  cmp qword ptr [rbp-56], 1
  jne .L1369
  .L1367x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1371
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1373
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1375
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1377
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_readsAfterIndex
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1378
  .L1377:
  mov rax, 0
  .L1378:
  test rax, rax
  je .L1379
  .L1378x:
  mov rax, [rbp-160]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1380
  .L1379:
  lea rax, [rip + rt_zero_ctor]
  .L1380:
  jmp .L1376
  .L1375:
  lea rax, [rip + rt_zero_ctor]
  .L1376:
  jmp .L1374
  .L1373:
  lea rax, [rip + rt_zero_ctor]
  .L1374:
  jmp .L1372
  .L1371:
  lea rax, [rip + rt_zero_ctor]
  .L1372:
  jmp .L1370
  .L1369:
  call rt_trap_impossible
  .L1370:
  .L1368:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite_lam1382
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite_lam1382:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  test rax, rax
  je .L1383
  mov rax, 1
  jmp .L1384
  .L1383:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  .L1384:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite_lam1387
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite_lam1387:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite:
  mov rax, 8090
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1381:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite_lam1382]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  test rax, rax
  je .L1385
  mov rax, [rbp-24]
  jmp .L1386
  .L1385:
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite_lam1387]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
  .L1386:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memReg:
  mov rax, 8091
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1388:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1389
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1391
  mov rax, 1
  jmp .L1392
  .L1391:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1388
  .L1392:
  jmp .L1390
  .L1389:
  cmp qword ptr [rbp-40], 0
  jne .L1393
  .L1389x:
  mov rax, 0
  jmp .L1394
  .L1393:
  call rt_trap_impossible
  .L1394:
  .L1390:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countReadsOf_lam1396
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countReadsOf_lam1396:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countReadsOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countReadsOf:
  mov rax, 8092
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1395:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countReadsOf_lam1396]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTestInstr
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTestInstr:
  mov rax, 8093
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1397:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTargetLabel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTargetLabel:
  mov rax, 8094
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1398:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardReads_lam1400
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardReads_lam1400:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTestInstr
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1401
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTargetLabel
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isDispLabel
  .L1401:
  mov rax, 0
  .L1402:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardReads
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardReads:
  mov rax, 8095
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1399:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardReads_lam1400]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispReg
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispReg:
  mov rax, 8096
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1403:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf:
  mov rax, 8097
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1404:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispReg
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispsOn_lam1406
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispsOn_lam1406:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispsOn
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispsOn:
  mov rax, 8098
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1405:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispsOn_lam1406]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeStateWrites
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeStateWrites:
  mov rax, 8099
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1407:
  mov rax, 2
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispsOn
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardReads
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-80], rax
  test rax, rax
  jle .L1408
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_countReadsOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L1408:
  mov rax, 0
  .L1409:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_uniqRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_uniqRegs:
  mov rax, 8100
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L1410:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1411
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memReg
  test rax, rax
  je .L1413
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L1410
  .L1413:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_uniqRegs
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
  .L1414:
  jmp .L1412
  .L1411:
  cmp qword ptr [rbp-32], 0
  jne .L1415
  .L1411x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1416
  .L1415:
  call rt_trap_impossible
  .L1416:
  .L1412:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_deadStateRegs_lam1418
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_deadStateRegs_lam1418:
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
  mov qword ptr [rbp-40], rsi
  mov rdi, rsi
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeStateWrites
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_deadStateRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_deadStateRegs:
  mov rax, 8101
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1417:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_deadStateRegs_lam1418]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_dispRegOf_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_uniqRegs
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthOpt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthOpt:
  mov rax, 8102
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1419:
  test rbx, rbx
  jge .L1420
  .L1419x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1421
  .L1420:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1422
  lea rax, [rip + rt_zero_ctor]
  jmp .L1423
  .L1422:
  cmp qword ptr [rbp-40], 1
  jne .L1424
  .L1422x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L1426
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L1427
  .L1426:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1419
  .L1427:
  jmp .L1425
  .L1424:
  call rt_trap_impossible
  .L1425:
  .L1423:
  .L1421:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupArms
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupArms:
  mov rax, 8103
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1428:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1429
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L1431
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1432
  .L1431:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1428
  .L1432:
  jmp .L1430
  .L1429:
  cmp qword ptr [rbp-40], 0
  jne .L1433
  .L1429x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1434
  .L1433:
  call rt_trap_impossible
  .L1434:
  .L1430:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_targetOfConst
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_targetOfConst:
  mov rax, 8104
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L1435:
  test rbx, rbx
  jge .L1436
  .L1435x:
  mov rax, 1
  jmp .L1437x
  .L1436:
  mov r11, rbx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_gt_int
  .L1437:
  test rax, rax
  je .L1438
  .L1437x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  jmp .L1439
  .L1438:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupArms
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1440
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthOpt
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1442
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  jmp .L1443
  .L1442:
  cmp qword ptr [rbp-128], 0
  jne .L1444
  .L1442x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+16]
  jmp .L1445
  .L1444:
  call rt_trap_impossible
  .L1445:
  .L1443:
  jmp .L1441
  .L1440:
  cmp qword ptr [rbp-104], 0
  jne .L1446
  .L1440x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+16]
  jmp .L1447
  .L1446:
  call rt_trap_impossible
  .L1447:
  .L1441:
  .L1439:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isQuadOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isQuadOf:
  mov rax, 8105
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1448:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 61
  jne .L1449
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1449:
  mov rax, 0
  .L1450:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_quadRefCount_lam1452
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_quadRefCount_lam1452:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isQuadOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_quadRefCount
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_quadRefCount:
  mov rax, 8106
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1451:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_quadRefCount_lam1452]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastInstr
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastInstr:
  mov rax, 8107
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L1453:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1454
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1456
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L1457
  .L1456:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1453
  .L1457:
  jmp .L1455
  .L1454:
  cmp qword ptr [rbp-32], 0
  jne .L1458
  .L1454x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1459
  .L1458:
  call rt_trap_impossible
  .L1459:
  .L1455:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardOnTest
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardOnTest:
  mov rax, 8108
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1460:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 26
  jne .L1461
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1463
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_eq
  jmp .L1464
  .L1463:
  mov rax, 0
  .L1464:
  test rax, rax
  je .L1465
  .L1464x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastInstr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1467
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 23
  jne .L1469
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1471
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L1473
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1475
  xor rax, rax
  mov r11, [rbp-200]
  cmp r11, 1
  setge al
  jmp .L1476
  .L1475:
  mov rax, 0
  .L1476:
  jmp .L1474
  .L1473:
  mov rax, 0
  .L1474:
  jmp .L1472
  .L1471:
  mov rax, 0
  .L1472:
  jmp .L1470
  .L1469:
  mov rax, 0
  .L1470:
  jmp .L1468
  .L1467:
  mov rax, 0
  .L1468:
  jmp .L1466
  .L1465:
  mov rax, 0
  .L1466:
  jmp .L1462
  .L1461:
  mov rax, 0
  .L1462:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardEdge
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardEdge:
  mov rax, 8109
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1477:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardOnTest
  test rax, rax
  je .L1478
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  jmp .L1479
  .L1478:
  mov rax, 0
  .L1479:
  test rax, rax
  je .L1480
  .L1479x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  .L1480:
  mov rax, 0
  .L1481:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nextBlockLabel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nextBlockLabel:
  mov rax, 8110
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1482:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1483
  lea rax, [rip + rt_zero_ctor]
  jmp .L1484
  .L1483:
  cmp qword ptr [rbp-32], 1
  jne .L1485
  .L1483x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1487
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 35
  jne .L1489
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1490
  .L1489:
  lea rax, [rip + rt_zero_ctor]
  .L1490:
  jmp .L1488
  .L1487:
  lea rax, [rip + rt_zero_ctor]
  .L1488:
  jmp .L1486
  .L1485:
  call rt_trap_impossible
  .L1486:
  .L1484:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies:
  mov rax, 8111
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L1491:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1492
  lea rax, [rip + rt_zero_ctor]
  jmp .L1493
  .L1492:
  cmp qword ptr [rbp-32], 1
  jne .L1494
  .L1492x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1496
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1498
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1500
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1502
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L1504
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L1506
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L1508
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L1510
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 0
  jne .L1512
  mov rax, [rbp-232]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Core_x46_not
  test rax, rax
  je .L1514
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1515
  .L1514:
  mov rax, 0
  .L1515:
  test rax, rax
  je .L1516
  .L1515x:
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L1517
  .L1516:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1517:
  jmp .L1513
  .L1512:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1513:
  jmp .L1511
  .L1510:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1511:
  jmp .L1509
  .L1508:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1509:
  jmp .L1507
  .L1506:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1507:
  jmp .L1505
  .L1504:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1505:
  jmp .L1503
  .L1502:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1503:
  jmp .L1501
  .L1500:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1501:
  jmp .L1499
  .L1498:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1499:
  jmp .L1497
  .L1496:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1497:
  jmp .L1495
  .L1494:
  call rt_trap_impossible
  .L1495:
  .L1493:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel:
  mov rax, 8112
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 4016
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4016], 0
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-3976], 0
  mov qword ptr [rbp-3968], 0
  mov qword ptr [rbp-3960], 0
  mov qword ptr [rbp-3952], 0
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rbp-3760], 0
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-3744], 0
  mov qword ptr [rbp-3736], 0
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rbp-3600], 0
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3552], 0
  mov qword ptr [rbp-3544], 0
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3520], 0
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-3384], 0
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rbp-3192], 0
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rbp-3128], 0
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3104], 0
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L1518:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1519
  lea rax, [rip + rt_zero_ctor]
  jmp .L1520
  .L1519:
  cmp qword ptr [rbp-32], 1
  jne .L1521
  .L1519x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 24
  jne .L1523
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1525
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1527
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1529
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 38
  jne .L1531
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L1533
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1535
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L1537
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L1539
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L1541
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 35
  jne .L1543
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L1545
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 0
  jne .L1547
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L1549
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L1551
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 0
  jne .L1553
  mov rdi, [rbp-184]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call rt_str_eq
  test rax, rax
  je .L1555
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-528], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+48], rax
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
  jmp .L1556
  .L1555:
  lea rax, [rip + rt_zero_ctor]
  .L1556:
  jmp .L1554
  .L1553:
  mov rax, [rbp-40]
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 23
  jne .L1557
  mov rdx, [rbp-560]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 0
  jne .L1559
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1561
  lea rax, [rip + rt_zero_ctor]
  jmp .L1562
  .L1561:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 1
  jne .L1563
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov qword ptr [rbp-656], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rbp-680], 0
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+16]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+24]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+32]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+40]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  jmp .L1564
  .L1563:
  cmp qword ptr [rbp-640], 0
  jne .L1565
  .L1563x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1566
  .L1565:
  call rt_trap_impossible
  .L1566:
  .L1564:
  .L1562:
  jmp .L1560
  .L1559:
  lea rax, [rip + rt_zero_ctor]
  .L1560:
  jmp .L1558
  .L1557:
  lea rax, [rip + rt_zero_ctor]
  .L1558:
  .L1554:
  jmp .L1552
  .L1551:
  mov rax, [rbp-40]
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 23
  jne .L1567
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-824], rax
  cmp qword ptr [rbp-824], 0
  jne .L1569
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1571
  lea rax, [rip + rt_zero_ctor]
  jmp .L1572
  .L1571:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 1
  jne .L1573
  mov rdx, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov qword ptr [rbp-872], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rbp-896], 0
  mov rax, [rdx]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-872]
  mov rax, [rdx+8]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-872]
  mov rax, [rdx+16]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-872]
  mov rax, [rdx+24]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-872]
  mov rax, [rdx+32]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-872]
  mov rax, [rdx+40]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  jmp .L1574
  .L1573:
  cmp qword ptr [rbp-856], 0
  jne .L1575
  .L1573x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1576
  .L1575:
  call rt_trap_impossible
  .L1576:
  .L1574:
  .L1572:
  jmp .L1570
  .L1569:
  lea rax, [rip + rt_zero_ctor]
  .L1570:
  jmp .L1568
  .L1567:
  lea rax, [rip + rt_zero_ctor]
  .L1568:
  .L1552:
  jmp .L1550
  .L1549:
  mov rax, [rbp-40]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1000], rax
  cmp qword ptr [rbp-1000], 23
  jne .L1577
  mov rdx, [rbp-992]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1040], rax
  cmp qword ptr [rbp-1040], 0
  jne .L1579
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1581
  lea rax, [rip + rt_zero_ctor]
  jmp .L1582
  .L1581:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 1
  jne .L1583
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov qword ptr [rbp-1088], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rbp-1112], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1088]
  mov rax, [rdx+8]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1088]
  mov rax, [rdx+16]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1088]
  mov rax, [rdx+24]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1088]
  mov rax, [rdx+32]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1088]
  mov rax, [rdx+40]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L1584
  .L1583:
  cmp qword ptr [rbp-1072], 0
  jne .L1585
  .L1583x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1586
  .L1585:
  call rt_trap_impossible
  .L1586:
  .L1584:
  .L1582:
  jmp .L1580
  .L1579:
  lea rax, [rip + rt_zero_ctor]
  .L1580:
  jmp .L1578
  .L1577:
  lea rax, [rip + rt_zero_ctor]
  .L1578:
  .L1550:
  jmp .L1548
  .L1547:
  mov rax, [rbp-40]
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1216], rax
  cmp qword ptr [rbp-1216], 23
  jne .L1587
  mov rdx, [rbp-1208]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1232], rax
  mov qword ptr [rbp-1208], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1256], rax
  cmp qword ptr [rbp-1256], 0
  jne .L1589
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rsi, rax
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1591
  lea rax, [rip + rt_zero_ctor]
  jmp .L1592
  .L1591:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L1593
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov qword ptr [rbp-1304], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rbp-1328], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1304]
  mov rax, [rdx+8]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1304]
  mov rax, [rdx+16]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1304]
  mov rax, [rdx+24]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1304]
  mov rax, [rdx+32]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1304]
  mov rax, [rdx+40]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  jmp .L1594
  .L1593:
  cmp qword ptr [rbp-1288], 0
  jne .L1595
  .L1593x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1596
  .L1595:
  call rt_trap_impossible
  .L1596:
  .L1594:
  .L1592:
  jmp .L1590
  .L1589:
  lea rax, [rip + rt_zero_ctor]
  .L1590:
  jmp .L1588
  .L1587:
  lea rax, [rip + rt_zero_ctor]
  .L1588:
  .L1548:
  jmp .L1546
  .L1545:
  mov rax, [rbp-40]
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1432], rax
  cmp qword ptr [rbp-1432], 23
  jne .L1597
  mov rdx, [rbp-1424]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1448], rax
  mov qword ptr [rbp-1424], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1472], rax
  cmp qword ptr [rbp-1472], 0
  jne .L1599
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rsi, rax
  mov qword ptr [rbp-1488], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1601
  lea rax, [rip + rt_zero_ctor]
  jmp .L1602
  .L1601:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1504], rax
  cmp qword ptr [rbp-1504], 1
  jne .L1603
  mov rdx, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1512], rax
  mov qword ptr [rbp-1520], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rbp-1544], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1520]
  mov rax, [rdx+8]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1520]
  mov rax, [rdx+16]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1520]
  mov rax, [rdx+24]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1520]
  mov rax, [rdx+32]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1520]
  mov rax, [rdx+40]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  jmp .L1604
  .L1603:
  cmp qword ptr [rbp-1504], 0
  jne .L1605
  .L1603x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1606
  .L1605:
  call rt_trap_impossible
  .L1606:
  .L1604:
  .L1602:
  jmp .L1600
  .L1599:
  lea rax, [rip + rt_zero_ctor]
  .L1600:
  jmp .L1598
  .L1597:
  lea rax, [rip + rt_zero_ctor]
  .L1598:
  .L1546:
  jmp .L1544
  .L1543:
  mov rax, [rbp-40]
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1648], rax
  cmp qword ptr [rbp-1648], 23
  jne .L1607
  mov rdx, [rbp-1640]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1664], rax
  mov qword ptr [rbp-1640], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1688], rax
  cmp qword ptr [rbp-1688], 0
  jne .L1609
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rsi, rax
  mov qword ptr [rbp-1704], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1611
  lea rax, [rip + rt_zero_ctor]
  jmp .L1612
  .L1611:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1720], rax
  cmp qword ptr [rbp-1720], 1
  jne .L1613
  mov rdx, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1728], rax
  mov qword ptr [rbp-1736], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rbp-1760], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1736]
  mov rax, [rdx+8]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1736]
  mov rax, [rdx+16]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1736]
  mov rax, [rdx+24]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1736]
  mov rax, [rdx+32]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1736]
  mov rax, [rdx+40]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  jmp .L1614
  .L1613:
  cmp qword ptr [rbp-1720], 0
  jne .L1615
  .L1613x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1616
  .L1615:
  call rt_trap_impossible
  .L1616:
  .L1614:
  .L1612:
  jmp .L1610
  .L1609:
  lea rax, [rip + rt_zero_ctor]
  .L1610:
  jmp .L1608
  .L1607:
  lea rax, [rip + rt_zero_ctor]
  .L1608:
  .L1544:
  jmp .L1542
  .L1541:
  mov rax, [rbp-40]
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1864], rax
  cmp qword ptr [rbp-1864], 23
  jne .L1617
  mov rdx, [rbp-1856]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1880], rax
  mov qword ptr [rbp-1856], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1904], rax
  cmp qword ptr [rbp-1904], 0
  jne .L1619
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rsi, rax
  mov qword ptr [rbp-1920], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1621
  lea rax, [rip + rt_zero_ctor]
  jmp .L1622
  .L1621:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1936], rax
  cmp qword ptr [rbp-1936], 1
  jne .L1623
  mov rdx, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1944], rax
  mov qword ptr [rbp-1952], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rbp-1976], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1952]
  mov rax, [rdx+8]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1952]
  mov rax, [rdx+16]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1952]
  mov rax, [rdx+24]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1952]
  mov rax, [rdx+32]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1952]
  mov rax, [rdx+40]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-2056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2064], 0
  jmp .L1624
  .L1623:
  cmp qword ptr [rbp-1936], 0
  jne .L1625
  .L1623x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1626
  .L1625:
  call rt_trap_impossible
  .L1626:
  .L1624:
  .L1622:
  jmp .L1620
  .L1619:
  lea rax, [rip + rt_zero_ctor]
  .L1620:
  jmp .L1618
  .L1617:
  lea rax, [rip + rt_zero_ctor]
  .L1618:
  .L1542:
  jmp .L1540
  .L1539:
  mov rax, [rbp-40]
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2080], rax
  cmp qword ptr [rbp-2080], 23
  jne .L1627
  mov rdx, [rbp-2072]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2096], rax
  mov qword ptr [rbp-2072], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2120], rax
  cmp qword ptr [rbp-2120], 0
  jne .L1629
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rsi, rax
  mov qword ptr [rbp-2136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1631
  lea rax, [rip + rt_zero_ctor]
  jmp .L1632
  .L1631:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2152], rax
  cmp qword ptr [rbp-2152], 1
  jne .L1633
  mov rdx, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2160], rax
  mov qword ptr [rbp-2168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rbp-2192], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2200], rax
  call rt_alloc32
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2168]
  mov rax, [rdx+8]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2168]
  mov rax, [rdx+16]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2168]
  mov rax, [rdx+24]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2168]
  mov rax, [rdx+32]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2168]
  mov rax, [rdx+40]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  jmp .L1634
  .L1633:
  cmp qword ptr [rbp-2152], 0
  jne .L1635
  .L1633x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1636
  .L1635:
  call rt_trap_impossible
  .L1636:
  .L1634:
  .L1632:
  jmp .L1630
  .L1629:
  lea rax, [rip + rt_zero_ctor]
  .L1630:
  jmp .L1628
  .L1627:
  lea rax, [rip + rt_zero_ctor]
  .L1628:
  .L1540:
  jmp .L1538
  .L1537:
  mov rax, [rbp-40]
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2296], rax
  cmp qword ptr [rbp-2296], 23
  jne .L1637
  mov rdx, [rbp-2288]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2312], rax
  mov qword ptr [rbp-2288], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2336], rax
  cmp qword ptr [rbp-2336], 0
  jne .L1639
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2352], rax
  mov rdi, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rsi, rax
  mov qword ptr [rbp-2352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1641
  lea rax, [rip + rt_zero_ctor]
  jmp .L1642
  .L1641:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2368], rax
  cmp qword ptr [rbp-2368], 1
  jne .L1643
  mov rdx, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2376], rax
  mov qword ptr [rbp-2384], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2400], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rbp-2408], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2416], rax
  call rt_alloc32
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2424], 0
  mov rdx, [rbp-2392]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2384]
  mov rax, [rdx+8]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2384]
  mov rax, [rdx+16]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2384]
  mov rax, [rdx+24]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2384]
  mov rax, [rdx+32]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2384]
  mov rax, [rdx+40]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2496], 0
  jmp .L1644
  .L1643:
  cmp qword ptr [rbp-2368], 0
  jne .L1645
  .L1643x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1646
  .L1645:
  call rt_trap_impossible
  .L1646:
  .L1644:
  .L1642:
  jmp .L1640
  .L1639:
  lea rax, [rip + rt_zero_ctor]
  .L1640:
  jmp .L1638
  .L1637:
  lea rax, [rip + rt_zero_ctor]
  .L1638:
  .L1538:
  jmp .L1536
  .L1535:
  mov rax, [rbp-40]
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2512], rax
  cmp qword ptr [rbp-2512], 23
  jne .L1647
  mov rdx, [rbp-2504]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2528], rax
  mov qword ptr [rbp-2504], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2552], rax
  cmp qword ptr [rbp-2552], 0
  jne .L1649
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rsi, rax
  mov qword ptr [rbp-2568], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1651
  lea rax, [rip + rt_zero_ctor]
  jmp .L1652
  .L1651:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-2576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2584], rax
  cmp qword ptr [rbp-2584], 1
  jne .L1653
  mov rdx, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2592], rax
  mov qword ptr [rbp-2600], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov qword ptr [rbp-2624], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  call rt_alloc32
  mov qword ptr [rbp-2640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2640], 0
  mov rdx, [rbp-2608]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2600]
  mov rax, [rdx+8]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2600]
  mov rax, [rdx+16]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2600]
  mov rax, [rdx+24]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2600]
  mov rax, [rdx+32]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2600]
  mov rax, [rdx+40]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-2608]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2712], 0
  jmp .L1654
  .L1653:
  cmp qword ptr [rbp-2584], 0
  jne .L1655
  .L1653x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1656
  .L1655:
  call rt_trap_impossible
  .L1656:
  .L1654:
  .L1652:
  jmp .L1650
  .L1649:
  lea rax, [rip + rt_zero_ctor]
  .L1650:
  jmp .L1648
  .L1647:
  lea rax, [rip + rt_zero_ctor]
  .L1648:
  .L1536:
  jmp .L1534
  .L1533:
  mov rax, [rbp-40]
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2728], rax
  cmp qword ptr [rbp-2728], 23
  jne .L1657
  mov rdx, [rbp-2720]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2744], rax
  mov qword ptr [rbp-2720], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2752], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2768], rax
  cmp qword ptr [rbp-2768], 0
  jne .L1659
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rbp-2784], rax
  mov rdi, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rsi, rax
  mov qword ptr [rbp-2784], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1661
  lea rax, [rip + rt_zero_ctor]
  jmp .L1662
  .L1661:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-2792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2800], rax
  cmp qword ptr [rbp-2800], 1
  jne .L1663
  mov rdx, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2808], rax
  mov qword ptr [rbp-2816], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2840], rax
  mov rdx, rax
  mov qword ptr [rbp-2840], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2816]
  mov rax, [rdx+8]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2816]
  mov rax, [rdx+16]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2816]
  mov rax, [rdx+24]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2816]
  mov rax, [rdx+32]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2816]
  mov rax, [rdx+40]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-2920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2928], 0
  jmp .L1664
  .L1663:
  cmp qword ptr [rbp-2800], 0
  jne .L1665
  .L1663x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1666
  .L1665:
  call rt_trap_impossible
  .L1666:
  .L1664:
  .L1662:
  jmp .L1660
  .L1659:
  lea rax, [rip + rt_zero_ctor]
  .L1660:
  jmp .L1658
  .L1657:
  lea rax, [rip + rt_zero_ctor]
  .L1658:
  .L1534:
  jmp .L1532
  .L1531:
  mov rax, [rbp-40]
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2944], rax
  cmp qword ptr [rbp-2944], 23
  jne .L1667
  mov rdx, [rbp-2936]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2960], rax
  mov qword ptr [rbp-2936], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2984], rax
  cmp qword ptr [rbp-2984], 0
  jne .L1669
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rbp-3000], rax
  mov rdi, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rsi, rax
  mov qword ptr [rbp-3000], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1671
  lea rax, [rip + rt_zero_ctor]
  jmp .L1672
  .L1671:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3016], rax
  cmp qword ptr [rbp-3016], 1
  jne .L1673
  mov rdx, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3024], rax
  mov qword ptr [rbp-3032], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rbp-3056], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3064], rax
  call rt_alloc32
  mov qword ptr [rbp-3072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3040]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3032]
  mov rax, [rdx+8]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3032]
  mov rax, [rdx+16]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3032]
  mov rax, [rdx+24]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3032]
  mov rax, [rdx+32]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3032]
  mov rax, [rdx+40]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3144], 0
  jmp .L1674
  .L1673:
  cmp qword ptr [rbp-3016], 0
  jne .L1675
  .L1673x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1676
  .L1675:
  call rt_trap_impossible
  .L1676:
  .L1674:
  .L1672:
  jmp .L1670
  .L1669:
  lea rax, [rip + rt_zero_ctor]
  .L1670:
  jmp .L1668
  .L1667:
  lea rax, [rip + rt_zero_ctor]
  .L1668:
  .L1532:
  jmp .L1530
  .L1529:
  mov rax, [rbp-40]
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3160], rax
  cmp qword ptr [rbp-3160], 23
  jne .L1677
  mov rdx, [rbp-3152]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3176], rax
  mov qword ptr [rbp-3152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3184], rax
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3200], rax
  cmp qword ptr [rbp-3200], 0
  jne .L1679
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov qword ptr [rbp-3216], rax
  mov rdi, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov rsi, rax
  mov qword ptr [rbp-3216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1681
  lea rax, [rip + rt_zero_ctor]
  jmp .L1682
  .L1681:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-3224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3232], rax
  cmp qword ptr [rbp-3232], 1
  jne .L1683
  mov rdx, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3240], rax
  mov qword ptr [rbp-3248], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3264], rax
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3272], rax
  mov rdx, rax
  mov qword ptr [rbp-3272], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3280], rax
  call rt_alloc32
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3288], 0
  mov rdx, [rbp-3256]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3248]
  mov rax, [rdx+8]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3248]
  mov rax, [rdx+16]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3248]
  mov rax, [rdx+24]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3248]
  mov rax, [rdx+32]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3248]
  mov rax, [rdx+40]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-3256]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3360], 0
  jmp .L1684
  .L1683:
  cmp qword ptr [rbp-3232], 0
  jne .L1685
  .L1683x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1686
  .L1685:
  call rt_trap_impossible
  .L1686:
  .L1684:
  .L1682:
  jmp .L1680
  .L1679:
  lea rax, [rip + rt_zero_ctor]
  .L1680:
  jmp .L1678
  .L1677:
  lea rax, [rip + rt_zero_ctor]
  .L1678:
  .L1530:
  jmp .L1528
  .L1527:
  mov rax, [rbp-40]
  mov qword ptr [rbp-3368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3376], rax
  cmp qword ptr [rbp-3376], 23
  jne .L1687
  mov rdx, [rbp-3368]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3392], rax
  mov qword ptr [rbp-3368], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3400], rax
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3416], rax
  cmp qword ptr [rbp-3416], 0
  jne .L1689
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3424], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3432], rax
  mov rdi, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov rsi, rax
  mov qword ptr [rbp-3432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1691
  lea rax, [rip + rt_zero_ctor]
  jmp .L1692
  .L1691:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3448], rax
  cmp qword ptr [rbp-3448], 1
  jne .L1693
  mov rdx, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3456], rax
  mov qword ptr [rbp-3464], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-3472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3480], rax
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rbp-3488], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3496], rax
  call rt_alloc32
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3504], 0
  mov rdx, [rbp-3472]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3464]
  mov rax, [rdx+8]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3464]
  mov rax, [rdx+16]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3464]
  mov rax, [rdx+24]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3464]
  mov rax, [rdx+32]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3464]
  mov rax, [rdx+40]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-3472]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-3568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3576], 0
  jmp .L1694
  .L1693:
  cmp qword ptr [rbp-3448], 0
  jne .L1695
  .L1693x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1696
  .L1695:
  call rt_trap_impossible
  .L1696:
  .L1694:
  .L1692:
  jmp .L1690
  .L1689:
  lea rax, [rip + rt_zero_ctor]
  .L1690:
  jmp .L1688
  .L1687:
  lea rax, [rip + rt_zero_ctor]
  .L1688:
  .L1528:
  jmp .L1526
  .L1525:
  mov rax, [rbp-40]
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3592], rax
  cmp qword ptr [rbp-3592], 23
  jne .L1697
  mov rdx, [rbp-3584]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3608], rax
  mov qword ptr [rbp-3584], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3616], rax
  mov rax, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3632], rax
  cmp qword ptr [rbp-3632], 0
  jne .L1699
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3640], rax
  mov rax, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3648], rax
  mov rdi, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov rsi, rax
  mov qword ptr [rbp-3648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1701
  lea rax, [rip + rt_zero_ctor]
  jmp .L1702
  .L1701:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-3656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3664], rax
  cmp qword ptr [rbp-3664], 1
  jne .L1703
  mov rdx, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3672], rax
  mov qword ptr [rbp-3680], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-3688], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3696], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rbp-3704], rax
  mov rdx, rax
  mov qword ptr [rbp-3704], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3712], rax
  call rt_alloc32
  mov qword ptr [rbp-3720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3720], 0
  mov rdx, [rbp-3688]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3680]
  mov rax, [rdx+8]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3680]
  mov rax, [rdx+16]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3680]
  mov rax, [rdx+24]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3680]
  mov rax, [rdx+32]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3680]
  mov rax, [rdx+40]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3680]
  mov qword ptr [rbp-3680], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov qword ptr [rbp-3784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3792], 0
  jmp .L1704
  .L1703:
  cmp qword ptr [rbp-3664], 0
  jne .L1705
  .L1703x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1706
  .L1705:
  call rt_trap_impossible
  .L1706:
  .L1704:
  .L1702:
  jmp .L1700
  .L1699:
  lea rax, [rip + rt_zero_ctor]
  .L1700:
  jmp .L1698
  .L1697:
  lea rax, [rip + rt_zero_ctor]
  .L1698:
  .L1526:
  jmp .L1524
  .L1523:
  mov rax, [rbp-40]
  mov qword ptr [rbp-3800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3808], rax
  cmp qword ptr [rbp-3808], 23
  jne .L1707
  mov rdx, [rbp-3800]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3824], rax
  mov qword ptr [rbp-3800], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3832], rax
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3848], rax
  cmp qword ptr [rbp-3848], 0
  jne .L1709
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3856], rax
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov qword ptr [rbp-3864], rax
  mov rdi, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov rsi, rax
  mov qword ptr [rbp-3864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  test rax, rax
  je .L1711
  lea rax, [rip + rt_zero_ctor]
  jmp .L1712
  .L1711:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-3872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3880], rax
  cmp qword ptr [rbp-3880], 1
  jne .L1713
  mov rdx, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3888], rax
  mov qword ptr [rbp-3896], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-3904], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3912], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rbp-3920], rax
  mov rdx, rax
  mov qword ptr [rbp-3920], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3928], rax
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3936], 0
  mov rdx, [rbp-3904]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3896]
  mov rax, [rdx+8]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3896]
  mov rax, [rdx+16]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3896]
  mov rax, [rdx+24]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3896]
  mov rax, [rdx+32]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3896]
  mov rax, [rdx+40]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov rax, [rdx+48]
  mov rdx, [rbp-3904]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-3904]
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-4000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4008], 0
  jmp .L1714
  .L1713:
  cmp qword ptr [rbp-3880], 0
  jne .L1715
  .L1713x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1716
  .L1715:
  call rt_trap_impossible
  .L1716:
  .L1714:
  .L1712:
  jmp .L1710
  .L1709:
  lea rax, [rip + rt_zero_ctor]
  .L1710:
  jmp .L1708
  .L1707:
  lea rax, [rip + rt_zero_ctor]
  .L1708:
  .L1524:
  jmp .L1522
  .L1521:
  call rt_trap_impossible
  .L1522:
  .L1520:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_refOf
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_refOf:
  mov rax, 8113
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1717:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 38
  jne .L1718
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call rt_str_eq
  jmp .L1719
  .L1718:
  cmp qword ptr [rbp-40], 36
  jne .L1720
  .L1718x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call rt_str_eq
  jmp .L1721
  .L1720:
  mov rax, 0
  .L1721:
  .L1719:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount_lam1723
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount_lam1723:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, rdx
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_refOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount:
  mov rax, 8114
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1722:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount_lam1723]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeArmLabels_lam1725
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeArmLabels_lam1725:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L1726
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_quadRefCount
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L1726:
  mov rax, 0
  .L1727:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeArmLabels
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeArmLabels:
  mov rax, 8115
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1724:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeArmLabels_lam1725]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift:
  mov rax, 8116
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1728:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1729
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1730
  .L1729:
  cmp qword ptr [rbp-40], 0
  jne .L1731
  .L1729x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1732
  .L1731:
  call rt_trap_impossible
  .L1732:
  .L1730:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selectOk
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selectOk:
  mov rax, 8117
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1733:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isChainDstReg
  test rax, rax
  je .L1734
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1735
  .L1734:
  mov rax, 0
  .L1735:
  test rax, rax
  je .L1736
  .L1735x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_touchesReg
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1737
  .L1736:
  mov rax, 0
  .L1737:
  test rax, rax
  je .L1738
  .L1737x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1739
  .L1738:
  mov rax, 0
  .L1739:
  test rax, rax
  je .L1740
  .L1739x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1741
  .L1740:
  mov rax, 0
  .L1741:
  test rax, rax
  je .L1742
  .L1741x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandUsesReg
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L1743
  .L1742:
  mov rax, 0
  .L1743:
  test rax, rax
  je .L1744
  .L1743x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L1746
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1747
  .L1746:
  cmp rbx, 2
  jne .L1748
  .L1746x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L1749
  .L1748:
  cmp rbx, 1
  jne .L1750
  .L1748x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1751
  .L1750:
  cmp rbx, 3
  jne .L1752
  .L1750x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1753
  .L1752:
  cmp rbx, 4
  jne .L1754
  .L1752x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1755
  .L1754:
  cmp rbx, 5
  jne .L1756
  .L1754x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1757
  .L1756:
  call rt_trap_impossible
  .L1757:
  .L1755:
  .L1753:
  .L1751:
  .L1749:
  .L1747:
  jmp .L1745
  .L1744:
  mov rax, 0
  .L1745:
  test rax, rax
  je .L1758
  .L1745x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount
  mov qword ptr [rbp-368], rax
  mov rax, 1
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call rt_eq_int
  jmp .L1759
  .L1758:
  mov rax, 0
  .L1759:
  test rax, rax
  je .L1760
  .L1759x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  .L1760:
  mov rax, 0
  .L1761:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selectEmit
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selectEmit:
  mov rax, 8118
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1616
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1762:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1763
  lea rax, [rip + rt_zero_ctor]
  jmp .L1764
  .L1763:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1764:
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_retargetRax_2]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1765
  mov rsi, [rbp-168]
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  jmp .L1766
  .L1765:
  sub rsp, 8
  mov rax, [rbp-168]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-152]
  call rt_apply
  add rsp, 16
  .L1766:
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L1767
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-392], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-408], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1767:
  cmp rbx, 2
  jne .L1769
  .L1767x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-536], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-552], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1769:
  cmp rbx, 1
  jne .L1771
  .L1769x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-704], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1771:
  cmp rbx, 3
  jne .L1773
  .L1771x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-144]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-968], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1032], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-888]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-880]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-872]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1773:
  cmp rbx, 4
  jne .L1775
  .L1773x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-144]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1232], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1264], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1296], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1775:
  cmp rbx, 5
  jne .L1777
  .L1775x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1448], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1480], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1496], rax
  call rt_alloc32
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1512], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1544], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1568], rdx
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1400]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1392]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1384]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1777:
  call rt_trap_impossible
  .L1778:
  .L1776:
  .L1774:
  .L1772:
  .L1770:
  .L1768:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce:
  mov rax, 8119
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1779:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1780
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1782
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L1784
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1786
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L1788
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_matchSel
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L1790
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selectOk
  test rax, rax
  je .L1792
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selectEmit
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L1793
  .L1792:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
  .L1793:
  jmp .L1791
  .L1790:
  cmp qword ptr [rbp-168], 0
  jne .L1794
  .L1790x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
  .L1794:
  call rt_trap_impossible
  .L1795:
  .L1791:
  jmp .L1789
  .L1788:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
  .L1789:
  jmp .L1787
  .L1786:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
  .L1787:
  jmp .L1785
  .L1784:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
  .L1785:
  jmp .L1783
  .L1782:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectLift
  .L1783:
  jmp .L1781
  .L1780:
  cmp qword ptr [rbp-40], 0
  jne .L1796
  .L1780x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1797
  .L1796:
  call rt_trap_impossible
  .L1797:
  .L1781:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectFuel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectFuel:
  mov rax, 8120
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1798:
  test rbx, rbx
  jg .L1799
  .L1798x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1800
  .L1799:
  mov rdi, [rbp-24]
  mov rsi, rdi
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectOnce
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1801
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1802
  .L1801:
  cmp qword ptr [rbp-40], 1
  jne .L1803
  .L1801x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  sub rbx, 1
  mov qword ptr [rbp-24], rax
  jmp .L1798
  .L1803:
  call rt_trap_impossible
  .L1804:
  .L1802:
  .L1800:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectPass
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectPass:
  mov rax, 8121
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1805:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectFuel
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardThreshold
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardThreshold:
  mov rax, 8122
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1806:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1807
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 24
  jne .L1809
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1811
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L1813
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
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
  jmp .L1814
  .L1813:
  lea rax, [rip + rt_zero_ctor]
  .L1814:
  jmp .L1812
  .L1811:
  lea rax, [rip + rt_zero_ctor]
  .L1812:
  jmp .L1810
  .L1809:
  cmp qword ptr [rbp-64], 26
  jne .L1815
  .L1809x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1817
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1818
  .L1817:
  lea rax, [rip + rt_zero_ctor]
  .L1818:
  jmp .L1816
  .L1815:
  lea rax, [rip + rt_zero_ctor]
  .L1816:
  .L1810:
  jmp .L1808
  .L1807:
  lea rax, [rip + rt_zero_ctor]
  .L1808:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotatedEdge
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotatedEdge:
  mov rax, 8123
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1819:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_invertJcc
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1820
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1821
  .L1820:
  cmp qword ptr [rbp-64], 0
  jne .L1822
  .L1820x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1823
  .L1822:
  call rt_trap_impossible
  .L1823:
  .L1821:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotatedBlock
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotatedBlock:
  mov rax, 8124
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, rdx
  mov qword ptr [rbp-40], rcx
  mov rax, r8
  .L1824:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardThreshold
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1825
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1827
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardThreshold
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1829
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1831
  xor rax, rax
  mov r11, [rbp-88]
  mov r10, [rbp-176]
  cmp r11, r10
  setl al
  jmp .L1832
  .L1831:
  mov rax, 0
  .L1832:
  test rax, rax
  je .L1833
  .L1832x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-136]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotatedEdge
  .L1833:
  lea rax, [rip + rt_zero_ctor]
  .L1834:
  jmp .L1830
  .L1829:
  cmp qword ptr [rbp-152], 0
  jne .L1835
  .L1829x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1836
  .L1835:
  call rt_trap_impossible
  .L1836:
  .L1830:
  jmp .L1828
  .L1827:
  cmp qword ptr [rbp-128], 0
  jne .L1837
  .L1827x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1838
  .L1837:
  call rt_trap_impossible
  .L1838:
  .L1828:
  jmp .L1826
  .L1825:
  cmp qword ptr [rbp-64], 0
  jne .L1839
  .L1825x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1840
  .L1839:
  call rt_trap_impossible
  .L1840:
  .L1826:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_jccHoldsSigned
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_jccHoldsSigned:
  mov rax, 8125
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  .L1841:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1842
  xor rax, rax
  cmp r12, rbx
  setg al
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1843
  .L1842:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1844
  xor rax, rax
  cmp r12, rbx
  setge al
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1845
  .L1844:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1846
  xor rax, rax
  cmp r12, rbx
  setl al
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1847
  .L1846:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1848
  xor rax, rax
  cmp r12, rbx
  setle al
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1849
  .L1848:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1850
  xor rax, rax
  cmp r12, rbx
  sete al
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1851
  .L1850:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1852
  xor rax, rax
  cmp r12, rbx
  sete al
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1853
  .L1852:
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1854
  xor rax, rax
  cmp r12, rbx
  sete al
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1855
  .L1854:
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1856
  xor rax, rax
  cmp r12, rbx
  sete al
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1857
  .L1856:
  lea rax, [rip + rt_zero_ctor]
  .L1857:
  .L1855:
  .L1853:
  .L1851:
  .L1849:
  .L1847:
  .L1845:
  .L1843:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardOutcome
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardOutcome:
  mov rax, 8126
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1858:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 24
  jne .L1859
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1861
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1863
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_constAt
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1865
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_jccHoldsSigned
  .L1865:
  cmp qword ptr [rbp-128], 0
  jne .L1867
  .L1865x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1868
  .L1867:
  call rt_trap_impossible
  .L1868:
  .L1866:
  jmp .L1864
  .L1863:
  lea rax, [rip + rt_zero_ctor]
  .L1864:
  jmp .L1862
  .L1861:
  lea rax, [rip + rt_zero_ctor]
  .L1862:
  jmp .L1860
  .L1859:
  cmp qword ptr [rbp-48], 26
  jne .L1869
  .L1859x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1871
  mov rdi, [rbp-176]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_constAt
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L1873
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  mov rax, 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_jccHoldsSigned
  .L1873:
  cmp qword ptr [rbp-200], 0
  jne .L1875
  .L1873x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1876
  .L1875:
  call rt_trap_impossible
  .L1876:
  .L1874:
  jmp .L1872
  .L1871:
  lea rax, [rip + rt_zero_ctor]
  .L1872:
  jmp .L1870
  .L1869:
  lea rax, [rip + rt_zero_ctor]
  .L1870:
  .L1860:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_resolveGuardEdge
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_resolveGuardEdge:
  mov rax, 8127
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1877:
  mov rax, [rbp-24]
  test rax, rax
  jg .L1878
  lea rax, [rip + rt_zero_ctor]
  jmp .L1879
  .L1878:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardOutcome
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1880
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L1882
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  jmp .L1883
  .L1882:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  .L1883:
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, 1
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L1881
  .L1880:
  cmp qword ptr [rbp-56], 0
  jne .L1884
  .L1880x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_invertJcc
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L1886
  lea rax, [rip + rt_zero_ctor]
  jmp .L1887
  .L1886:
  cmp qword ptr [rbp-184], 1
  jne .L1888
  .L1886x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L1890
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_resolveGuardEdge
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L1892
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-296]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L1893
  .L1892:
  cmp qword ptr [rbp-288], 0
  jne .L1894
  .L1892x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1895
  .L1894:
  call rt_trap_impossible
  .L1895:
  .L1893:
  jmp .L1891
  .L1890:
  cmp qword ptr [rbp-232], 0
  jne .L1896
  .L1890x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rbp-472], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  mov rax, 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L1897
  .L1896:
  call rt_trap_impossible
  .L1897:
  .L1891:
  jmp .L1889
  .L1888:
  call rt_trap_impossible
  .L1889:
  .L1887:
  jmp .L1885
  .L1884:
  call rt_trap_impossible
  .L1885:
  .L1881:
  .L1879:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropLastJmp
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropLastJmp:
  mov rax, 8128
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1898:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1899
  lea rax, [rip + rt_zero_ctor]
  jmp .L1900
  .L1899:
  cmp qword ptr [rbp-40], 1
  jne .L1901
  .L1899x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1903
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 36
  jne .L1905
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call rt_str_eq
  test rax, rax
  je .L1907
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1908
  .L1907:
  lea rax, [rip + rt_zero_ctor]
  .L1908:
  jmp .L1906
  .L1905:
  lea rax, [rip + rt_zero_ctor]
  .L1906:
  jmp .L1904
  .L1903:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropLastJmp
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1909
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1910
  .L1909:
  cmp qword ptr [rbp-128], 0
  jne .L1911
  .L1909x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1912
  .L1911:
  call rt_trap_impossible
  .L1912:
  .L1910:
  .L1904:
  jmp .L1902
  .L1901:
  call rt_trap_impossible
  .L1902:
  .L1900:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_trimFallthrough
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_trimFallthrough:
  mov rax, 8129
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1913:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nextBlockLabel
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1914
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropLastJmp
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1916
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  jmp .L1917
  .L1916:
  cmp qword ptr [rbp-64], 0
  jne .L1918
  .L1916x:
  mov rax, [rbp-24]
  jmp .L1919
  .L1918:
  call rt_trap_impossible
  .L1919:
  .L1917:
  jmp .L1915
  .L1914:
  cmp qword ptr [rbp-40], 0
  jne .L1920
  .L1914x:
  mov rax, [rbp-24]
  jmp .L1921
  .L1920:
  call rt_trap_impossible
  .L1921:
  .L1915:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlock
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlock:
  mov rax, 8130
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1922:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTerm
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1923
  mov rax, [rbp-32]
  jmp .L1924
  .L1923:
  cmp qword ptr [rbp-64], 1
  jne .L1925
  .L1923x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 36
  jne .L1927
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1929
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-88]
  mov r8, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotatedBlock
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L1931
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  jmp .L1932
  .L1931:
  cmp qword ptr [rbp-168], 0
  jne .L1933
  .L1931x:
  mov rdi, [rbp-16]
  mov rsi, 8
  mov rdx, [rbp-88]
  mov rcx, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_resolveGuardEdge
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L1935
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L1937
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_trimFallthrough
  .L1937:
  mov rax, [rbp-32]
  .L1938:
  jmp .L1936
  .L1935:
  cmp qword ptr [rbp-192], 0
  jne .L1939
  .L1935x:
  mov rax, [rbp-32]
  jmp .L1940
  .L1939:
  call rt_trap_impossible
  .L1940:
  .L1936:
  jmp .L1934
  .L1933:
  call rt_trap_impossible
  .L1934:
  .L1932:
  jmp .L1930
  .L1929:
  cmp qword ptr [rbp-144], 0
  jne .L1941
  .L1929x:
  mov rax, [rbp-32]
  jmp .L1942
  .L1941:
  call rt_trap_impossible
  .L1942:
  .L1930:
  jmp .L1928
  .L1927:
  mov rax, [rbp-32]
  .L1928:
  jmp .L1926
  .L1925:
  call rt_trap_impossible
  .L1926:
  .L1924:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocksGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocksGo:
  mov rax, 8131
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1943:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1944
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlock
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocksGo
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1944:
  cmp qword ptr [rbp-48], 0
  jne .L1946
  .L1944x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1947
  .L1946:
  call rt_trap_impossible
  .L1947:
  .L1945:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocks
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocks:
  mov rax, 8132
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1948:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocksGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selfBodySub
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selfBodySub:
  mov rax, 8133
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1949:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1950
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L1952
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_straightBetween
  test rax, rax
  je .L1954
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastInstr
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1956
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 23
  jne .L1958
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1960
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1962
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  cmp rax, 1
  jl .L1964
  mov rax, [rbp-136]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1965
  .L1964:
  lea rax, [rip + rt_zero_ctor]
  .L1965:
  jmp .L1963
  .L1962:
  lea rax, [rip + rt_zero_ctor]
  .L1963:
  jmp .L1961
  .L1960:
  mov rax, [rbp-128]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1966
  mov rax, [rbp-144]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L1968
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  cmp rax, -1
  jg .L1970
  mov rax, [rbp-136]
  mov qword ptr [rbp-272], rax
  mov rax, 0
  mov r11, [rbp-264]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1971
  .L1970:
  lea rax, [rip + rt_zero_ctor]
  .L1971:
  jmp .L1969
  .L1968:
  lea rax, [rip + rt_zero_ctor]
  .L1969:
  jmp .L1967
  .L1966:
  lea rax, [rip + rt_zero_ctor]
  .L1967:
  .L1961:
  jmp .L1959
  .L1958:
  lea rax, [rip + rt_zero_ctor]
  .L1959:
  jmp .L1957
  .L1956:
  lea rax, [rip + rt_zero_ctor]
  .L1957:
  jmp .L1955
  .L1954:
  lea rax, [rip + rt_zero_ctor]
  .L1955:
  jmp .L1953
  .L1952:
  lea rax, [rip + rt_zero_ctor]
  .L1953:
  jmp .L1951
  .L1950:
  lea rax, [rip + rt_zero_ctor]
  .L1951:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selfGuard
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selfGuard:
  mov rax, 8134
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1972:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1973
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L1975
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1977
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 26
  jne .L1979
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1981
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 38
  jne .L1983
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-168]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L1985
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1987
  mov rax, [rbp-128]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1988
  .L1987:
  lea rax, [rip + rt_zero_ctor]
  .L1988:
  jmp .L1986
  .L1985:
  lea rax, [rip + rt_zero_ctor]
  .L1986:
  jmp .L1984
  .L1983:
  lea rax, [rip + rt_zero_ctor]
  .L1984:
  jmp .L1982
  .L1981:
  lea rax, [rip + rt_zero_ctor]
  .L1982:
  jmp .L1980
  .L1979:
  lea rax, [rip + rt_zero_ctor]
  .L1980:
  jmp .L1978
  .L1977:
  lea rax, [rip + rt_zero_ctor]
  .L1978:
  jmp .L1976
  .L1975:
  lea rax, [rip + rt_zero_ctor]
  .L1976:
  jmp .L1974
  .L1973:
  lea rax, [rip + rt_zero_ctor]
  .L1974:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks:
  mov rax, 8135
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L1989:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1990
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1992
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selfBodySub
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1994
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_selfGuard
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1996
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1996:
  cmp qword ptr [rbp-128], 1
  jne .L1998
  .L1996x:
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2000
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-240], rax
  mov rax, 1
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  call rt_ge_int
  jmp .L2001
  .L2000:
  mov rax, 0
  .L2001:
  test rax, rax
  je .L2002
  .L2001x:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call rt_str_eq
  jmp .L2003
  .L2002:
  mov rax, 0
  .L2003:
  test rax, rax
  je .L2004
  .L2003x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L2004:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L1998:
  call rt_trap_impossible
  .L1999:
  .L1997:
  jmp .L1995
  .L1994:
  cmp qword ptr [rbp-96], 0
  jne .L2006
  .L1994x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L2006:
  call rt_trap_impossible
  .L2007:
  .L1995:
  jmp .L1993
  .L1992:
  cmp qword ptr [rbp-64], 0
  jne .L2008
  .L1992x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L2009
  .L2008:
  call rt_trap_impossible
  .L2009:
  .L1993:
  jmp .L1991
  .L1990:
  cmp qword ptr [rbp-32], 0
  jne .L2010
  .L1990x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2011
  .L2010:
  call rt_trap_impossible
  .L2011:
  .L1991:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfLoops
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfLoops:
  mov rax, 8136
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2012:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitBlocks
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfBlocks
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagCandidateRegs
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagCandidateRegs:
  mov rax, 8137
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-24], rdx
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-72], rdx
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-104], rdx
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-136], rdx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-168], rdx
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-184], rdx
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-200], rdx
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-216], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isCallLike
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isCallLike:
  mov rax, 8138
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2013:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 57
  jne .L2014
  mov rax, 1
  jmp .L2015
  .L2014:
  cmp rbx, 40
  jne .L2016
  .L2014x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2017
  .L2016:
  cmp rbx, 39
  jne .L2018
  .L2016x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2019
  .L2018:
  mov rax, 0
  .L2019:
  .L2017:
  .L2015:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike_lam2021
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike_lam2021:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rdx
  test rsi, rsi
  je .L2022
  mov rax, 1
  jmp .L2023
  .L2022:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isCallLike
  .L2023:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike:
  mov rax, 8139
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2020:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike_lam2021_2]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTestAt
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTestAt:
  mov rax, 8140
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2024:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 24
  jne .L2025
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L2027
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L2027:
  mov rax, 0
  .L2028:
  jmp .L2026
  .L2025:
  cmp qword ptr [rbp-40], 26
  jne .L2029
  .L2025x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2031
  mov rdi, [rbp-96]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L2031:
  mov rax, 0
  .L2032:
  jmp .L2030
  .L2029:
  mov rax, 0
  .L2030:
  .L2026:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_refsLabel
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_refsLabel:
  mov rax, 8141
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2033:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 38
  jne .L2034
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L2034:
  cmp qword ptr [rbp-40], 36
  jne .L2036
  .L2034x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L2036:
  mov rax, 0
  .L2037:
  .L2035:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_allBefore
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_allBefore:
  mov rax, 8142
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L2038:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L2039
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  cmp rax, rbx
  jge .L2041
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L2038
  .L2041:
  mov rax, 0
  .L2042:
  jmp .L2040
  .L2039:
  cmp qword ptr [rbp-40], 0
  jne .L2043
  .L2039x:
  mov rax, 1
  jmp .L2044
  .L2043:
  call rt_trap_impossible
  .L2044:
  .L2040:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthInstr
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthInstr:
  mov rax, 8143
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L2045:
  test rbx, rbx
  jge .L2046
  .L2045x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2047
  .L2046:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L2048
  lea rax, [rip + rt_zero_ctor]
  jmp .L2049
  .L2048:
  cmp qword ptr [rbp-40], 1
  jne .L2050
  .L2048x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L2052
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L2053
  .L2052:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L2045
  .L2053:
  jmp .L2051
  .L2050:
  call rt_trap_impossible
  .L2051:
  .L2049:
  .L2047:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelBefore
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelBefore:
  mov rax, 8144
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2054:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthInstr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L2055
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 35
  jne .L2057
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2058
  .L2057:
  lea rax, [rip + rt_zero_ctor]
  .L2058:
  jmp .L2056
  .L2055:
  lea rax, [rip + rt_zero_ctor]
  .L2056:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead_lam2060
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead_lam2060:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead_lam2069
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead_lam2069:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_refsLabel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead:
  mov rax, 8145
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2059:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead_lam2060]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L2061
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L2063
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_guardTestAt
  test rax, rax
  je .L2065
  mov rdi, [rbp-112]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelBefore
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L2067
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead_lam2069]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-112]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_allBefore
  .L2067:
  cmp qword ptr [rbp-144], 0
  jne .L2070
  .L2067x:
  mov rax, 0
  jmp .L2071
  .L2070:
  call rt_trap_impossible
  .L2071:
  .L2068:
  jmp .L2066
  .L2065:
  mov rax, 0
  .L2066:
  jmp .L2064
  .L2063:
  mov rax, 0
  .L2064:
  jmp .L2062
  .L2061:
  mov rax, 0
  .L2062:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_droppableWrite
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_droppableWrite:
  mov rax, 8146
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2072:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L2073
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L2075
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L2077
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdi, [rbp-80]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L2077:
  cmp qword ptr [rbp-96], 1
  jne .L2079
  .L2077x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdi, [rbp-80]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L2079:
  mov rax, 0
  .L2080:
  .L2078:
  jmp .L2076
  .L2075:
  mov rax, 0
  .L2076:
  jmp .L2074
  .L2073:
  mov rax, 0
  .L2074:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead_lam2082
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead_lam2082:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead_lam2089
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead_lam2089:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L2090
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_droppableWrite
  jmp .L2091
  .L2090:
  mov rax, 0
  .L2091:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead:
  mov rax, 8147
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2081:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead_lam2082]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L2083
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L2085
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  jmp .L2086
  .L2085:
  mov rax, -1
  .L2086:
  jmp .L2084
  .L2083:
  mov rax, -1
  .L2084:
  mov qword ptr [rbp-112], rax
  test rax, rax
  jge .L2087
  lea rax, [rip + rt_zero_ctor]
  jmp .L2088
  .L2087:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead_lam2089]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-136], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L2088:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2095
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2095:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagRegDead
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2098
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2098:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_writesAfterRead
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2099
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2099:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memIndex
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites:
  mov rax, 8148
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2092:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hasCallLike
  test rax, rax
  je .L2093
  mov rax, [rbp-16]
  jmp .L2094
  .L2093:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2095]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Regs_x46_flagCandidateRegs]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L2096
  mov rax, [rbp-16]
  jmp .L2097
  .L2096:
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2098]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites_lam2099]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L2097:
  .L2094:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_targetGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_targetGo:
  mov rax, 8149
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2100:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2101
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 35
  jne .L2103
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2100
  .L2103:
  cmp qword ptr [rbp-80], 38
  jne .L2105
  .L2103x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  test rax, rax
  je .L2107
  mov rdi, [rbp-128]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L2108
  .L2107:
  mov rax, 0
  .L2108:
  test rax, rax
  je .L2109
  .L2108x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2100
  .L2109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2100
  .L2105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2100
  .L2106:
  .L2104:
  jmp .L2102
  .L2101:
  cmp qword ptr [rbp-48], 0
  jne .L2111
  .L2101x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L2112
  .L2111:
  call rt_trap_impossible
  .L2112:
  .L2102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backwardJccTargets
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backwardJccTargets:
  mov rax, 8150
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2113:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_targetGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockLength
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockLength:
  mov rax, 8151
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L2114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2115
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 35
  jne .L2117
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L2118
  .L2117:
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockLength
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L2118:
  jmp .L2116
  .L2115:
  cmp qword ptr [rbp-32], 0
  jne .L2119
  .L2115x:
  mov rax, 0
  jmp .L2120
  .L2119:
  call rt_trap_impossible
  .L2120:
  .L2116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo:
  mov rax, 8152
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2121:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2122
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 63
  jne .L2124
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L2125
  .L2124:
  cmp qword ptr [rbp-80], 35
  jne .L2126
  .L2124x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memStr
  test rax, rax
  je .L2128
  mov rdi, [rbp-16]
  call vuna_Core_x46_not
  jmp .L2129
  .L2128:
  mov rax, 0
  .L2129:
  test rax, rax
  je .L2130
  .L2129x:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockLength
  mov qword ptr [rbp-152], rax
  mov rax, 16
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  call rt_le_int
  jmp .L2131
  .L2130:
  mov rax, 0
  .L2131:
  test rax, rax
  je .L2132
  .L2131x:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_blockLength
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  call rt_gt_int
  jmp .L2133
  .L2132:
  mov rax, 0
  .L2133:
  test rax, rax
  je .L2134
  .L2133x:
  mov rax, 4
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 63
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-208], rax
  mov rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L2135
  .L2134:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rax, 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2135:
  jmp .L2127
  .L2126:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-320], rax
  mov rax, 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2127:
  .L2125:
  jmp .L2123
  .L2122:
  cmp qword ptr [rbp-48], 0
  jne .L2136
  .L2122x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2137
  .L2136:
  call rt_trap_impossible
  .L2137:
  .L2123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignSmallLoops
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignSmallLoops:
  mov rax, 8153
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2138:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_backwardJccTargets
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneArms
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneArms:
  mov rax, 8154
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2139:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupArms
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L2140
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L2142
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L2144
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2145
  .L2144:
  lea rax, [rip + rt_zero_ctor]
  .L2145:
  jmp .L2143
  .L2142:
  lea rax, [rip + rt_zero_ctor]
  .L2143:
  jmp .L2141
  .L2140:
  cmp qword ptr [rbp-64], 0
  jne .L2146
  .L2140x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2147
  .L2146:
  call rt_trap_impossible
  .L2147:
  .L2141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_producer01
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_producer01:
  mov rax, 8155
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2148:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthInstr
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L2149
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 23
  jne .L2151
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L2153
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L2155
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L2157
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L2159
  mov rax, [rbp-16]
  sub rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nthInstr
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L2161
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 27
  jne .L2163
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L2165
  mov rax, 1
  jmp .L2166
  .L2165:
  mov rax, 0
  .L2166:
  jmp .L2164
  .L2163:
  mov rax, 0
  .L2164:
  jmp .L2162
  .L2161:
  mov rax, 0
  .L2162:
  jmp .L2160
  .L2159:
  mov rax, 0
  .L2160:
  jmp .L2158
  .L2157:
  mov rax, 0
  .L2158:
  jmp .L2156
  .L2155:
  mov rax, 0
  .L2156:
  jmp .L2154
  .L2153:
  mov rax, 0
  .L2154:
  jmp .L2152
  .L2151:
  mov rax, 0
  .L2152:
  jmp .L2150
  .L2149:
  mov rax, 0
  .L2150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneWrite
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneWrite:
  mov rax, 8156
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2167:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_indexInstrs
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lastWriteTo
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L2168
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L2170
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L2172
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L2174
  mov rdx, [rbp-144]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L2176
  mov rdi, [rbp-136]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2178
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_producer01
  .L2178:
  mov rax, 0
  .L2179:
  jmp .L2177
  .L2176:
  mov rax, 0
  .L2177:
  jmp .L2175
  .L2174:
  mov rax, 0
  .L2175:
  jmp .L2173
  .L2172:
  mov rax, 0
  .L2173:
  jmp .L2171
  .L2170:
  mov rax, 0
  .L2171:
  jmp .L2169
  .L2168:
  cmp qword ptr [rbp-56], 0
  jne .L2180
  .L2168x:
  mov rax, 0
  jmp .L2181
  .L2180:
  call rt_trap_impossible
  .L2181:
  .L2169:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneEdge
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneEdge:
  mov rax, 8157
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L2182:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneWrite
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L2183
  lea rax, [rip + rt_zero_ctor]
  jmp .L2184
  .L2183:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L2185
  lea rax, [rip + rt_zero_ctor]
  jmp .L2186
  .L2185:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneArms
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L2187
  lea rax, [rip + rt_zero_ctor]
  jmp .L2188
  .L2187:
  cmp qword ptr [rbp-120], 1
  jne .L2189
  .L2187x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_invertJcc
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L2191
  lea rax, [rip + rt_zero_ctor]
  jmp .L2192
  .L2191:
  cmp qword ptr [rbp-160], 1
  jne .L2193
  .L2191x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardOnTest
  test rax, rax
  je .L2195
  lea rax, [rip + rt_zero_ctor]
  jmp .L2196
  .L2195:
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2196:
  mov qword ptr [rbp-232], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  call vuna_Eq_e3b81211eb806eeb_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nextBlockLabel
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L2197
  mov rax, [rbp-184]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2198
  .L2197:
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  mov rax, [rbp-184]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2198:
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-520], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2194
  .L2193:
  call rt_trap_impossible
  .L2194:
  .L2192:
  jmp .L2190
  .L2189:
  call rt_trap_impossible
  .L2190:
  .L2188:
  .L2186:
  .L2184:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlock
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlock:
  mov rax, 8158
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 640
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
  .L2199:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitTerm
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L2200
  mov rax, [rbp-64]
  jmp .L2201
  .L2200:
  cmp qword ptr [rbp-96], 1
  jne .L2202
  .L2200x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 36
  jne .L2204
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupGuard
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L2206
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_lookupDisp
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L2208
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_constAt
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L2210
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_invertJcc
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L2212
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-24]
  mov rdx, [rbp-280]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_targetOfConst
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fallLabelOf
  mov qword ptr [rbp-336], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  call vuna_Eq_e3b81211eb806eeb_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_nextBlockLabel
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, rax
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L2214
  lea rax, [rip + rt_zero_ctor]
  jmp .L2215
  .L2214:
  mov rax, [rbp-328]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2215:
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-120]
  mov rdx, [rbp-328]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_fastGuardEdge
  test rax, rax
  je .L2216
  lea rax, [rip + rt_zero_ctor]
  jmp .L2217
  .L2216:
  mov rax, [rbp-184]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2217:
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_memReg
  test rax, rax
  je .L2218
  mov rax, [rbp-232]
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropConstWrite
  jmp .L2219
  .L2218:
  mov rax, [rbp-120]
  .L2219:
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L2212:
  cmp qword ptr [rbp-312], 0
  jne .L2220
  .L2212x:
  mov rax, [rbp-64]
  jmp .L2221
  .L2220:
  call rt_trap_impossible
  .L2221:
  .L2213:
  jmp .L2211
  .L2210:
  cmp qword ptr [rbp-272], 0
  jne .L2222
  .L2210x:
  mov rdi, [rbp-232]
  mov rsi, [rbp-184]
  mov rdx, [rbp-120]
  mov rcx, [rbp-24]
  mov r8, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroOneEdge
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L2224
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  jmp .L2225
  .L2224:
  cmp qword ptr [rbp-632], 0
  jne .L2226
  .L2224x:
  mov rax, [rbp-64]
  jmp .L2227
  .L2226:
  call rt_trap_impossible
  .L2227:
  .L2225:
  jmp .L2223
  .L2222:
  call rt_trap_impossible
  .L2223:
  .L2211:
  jmp .L2209
  .L2208:
  cmp qword ptr [rbp-224], 0
  jne .L2228
  .L2208x:
  mov rax, [rbp-64]
  jmp .L2229
  .L2228:
  call rt_trap_impossible
  .L2229:
  .L2209:
  jmp .L2207
  .L2206:
  cmp qword ptr [rbp-176], 0
  jne .L2230
  .L2206x:
  mov rax, [rbp-64]
  jmp .L2231
  .L2230:
  call rt_trap_impossible
  .L2231:
  .L2207:
  jmp .L2205
  .L2204:
  mov rax, [rbp-64]
  .L2205:
  jmp .L2203
  .L2202:
  call rt_trap_impossible
  .L2203:
  .L2201:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlocks
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlocks:
  mov rax, 8159
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L2232:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L2233
  lea rax, [rip + rt_zero_ctor]
  jmp .L2234
  .L2233:
  cmp qword ptr [rbp-80], 1
  jne .L2235
  .L2233x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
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
  mov qword ptr [rbp-128], 0
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlock
  add rsp, 16
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-224], rax
  sub rsp, 8
  mov qword ptr [rbp-224], 0
  push rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlocks
  add rsp, 16
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L2235:
  call rt_trap_impossible
  .L2236:
  .L2234:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains:
  mov rax, 8160
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 1936
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L2237:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2238
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L2240
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L2242
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L2244
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L2246
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L2248
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 23
  jne .L2250
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call rt_str_eq
  test rax, rax
  je .L2252
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L2254
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L2256
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L2258
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 21
  jne .L2260
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 1
  jne .L2262
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 23
  jne .L2264
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-432], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov qword ptr [rbp-440], 0
  call rt_str_eq
  test rax, rax
  je .L2266
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 0
  jne .L2268
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 1
  jne .L2270
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L2272
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L2274
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 25
  jne .L2276
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov qword ptr [rbp-520], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, rax
  mov qword ptr [rbp-568], 0
  call rt_str_eq
  test rax, rax
  je .L2278
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  cmp qword ptr [rbp-584], 0
  jne .L2280
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L2282
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 23
  jne .L2284
  mov rdx, [rbp-632]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov qword ptr [rbp-632], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-672], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, rax
  mov qword ptr [rbp-680], 0
  call rt_str_eq
  test rax, rax
  je .L2286
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 1
  jne .L2288
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  cmp qword ptr [rbp-720], 1
  jne .L2290
  mov rdx, [rbp-712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 0
  jne .L2292
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov qword ptr [rbp-744], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L2294
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 0
  jne .L2296
  mov rdx, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2298
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-840], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, rax
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2299
  .L2298:
  mov rax, 0
  .L2299:
  test rax, rax
  je .L2300
  .L2299x:
  mov rdi, [rbp-328]
  mov rsi, [rbp-544]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2301
  .L2300:
  mov rax, 0
  .L2301:
  test rax, rax
  je .L2302
  .L2301x:
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, [rbp-656]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2303
  .L2302:
  mov rax, 0
  .L2303:
  test rax, rax
  je .L2304
  .L2303x:
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2305
  .L2304:
  mov rax, 0
  .L2305:
  test rax, rax
  je .L2306
  .L2305x:
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2307
  .L2306:
  mov rax, 0
  .L2307:
  test rax, rax
  je .L2308
  .L2307x:
  mov rdi, [rbp-328]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg
  jmp .L2309
  .L2308:
  mov rax, 0
  .L2309:
  test rax, rax
  je .L2310
  .L2309x:
  mov rdi, [rbp-144]
  mov rsi, [rbp-328]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-856], rax
  mov rdi, rax
  mov qword ptr [rbp-856], 0
  call vuna_Core_x46_not
  jmp .L2311
  .L2310:
  mov rax, 0
  .L2311:
  test rax, rax
  je .L2312
  .L2311x:
  mov rdi, [rbp-272]
  mov rsi, [rbp-328]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-864], rax
  mov rdi, rax
  mov qword ptr [rbp-864], 0
  call vuna_Core_x46_not
  jmp .L2313
  .L2312:
  mov rax, 0
  .L2313:
  test rax, rax
  je .L2314
  .L2313x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-904], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-952], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-944]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-952]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-984], rax
  mov rax, 1
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L2315
  .L2314:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2315:
  jmp .L2297
  .L2296:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2297:
  jmp .L2295
  .L2294:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2295:
  jmp .L2293
  .L2292:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2293:
  jmp .L2291
  .L2290:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2291:
  jmp .L2289
  .L2288:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2289:
  jmp .L2287
  .L2286:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1376], rax
  call rt_alloc32
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2287:
  jmp .L2285
  .L2284:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2285:
  jmp .L2283
  .L2282:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2283:
  jmp .L2281
  .L2280:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2281:
  jmp .L2279
  .L2278:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2279:
  jmp .L2277
  .L2276:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1496], rax
  call rt_alloc32
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2277:
  jmp .L2275
  .L2274:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2275:
  jmp .L2273
  .L2272:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2273:
  jmp .L2271
  .L2270:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2271:
  jmp .L2269
  .L2268:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1584], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1592], rax
  call rt_alloc32
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2269:
  jmp .L2267
  .L2266:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2267:
  jmp .L2265
  .L2264:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2265:
  jmp .L2263
  .L2262:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1656], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1664], rax
  call rt_alloc32
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2263:
  jmp .L2261
  .L2260:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2261:
  jmp .L2259
  .L2258:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2259:
  jmp .L2257
  .L2256:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2257:
  jmp .L2255
  .L2254:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1760], rax
  call rt_alloc32
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2255:
  jmp .L2253
  .L2252:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2253:
  jmp .L2251
  .L2250:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1800], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1808], rax
  call rt_alloc32
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2251:
  jmp .L2249
  .L2248:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2249:
  jmp .L2247
  .L2246:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2247:
  jmp .L2245
  .L2244:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1872], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2245:
  jmp .L2243
  .L2242:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1896], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2243:
  jmp .L2241
  .L2240:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2241:
  jmp .L2239
  .L2238:
  cmp qword ptr [rbp-32], 0
  jne .L2316
  .L2238x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2317
  .L2316:
  call rt_trap_impossible
  .L2317:
  .L2239:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_setsFlagsOp
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_setsFlagsOp:
  mov rax, 8161
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2318:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L2319
  mov rax, 1
  jmp .L2320x
  .L2319:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L2320:
  test rax, rax
  je .L2321
  .L2320x:
  mov rax, 1
  jmp .L2322x
  .L2321:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L2322:
  test rax, rax
  je .L2323
  .L2322x:
  mov rax, 1
  jmp .L2324x
  .L2323:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L2324:
  test rax, rax
  je .L2325
  .L2324x:
  mov rax, 1
  jmp .L2326x
  .L2325:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L2326:
  test rax, rax
  je .L2327
  .L2326x:
  mov rax, 1
  jmp .L2328x
  .L2327:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L2328:
  test rax, rax
  je .L2329
  .L2328x:
  mov rax, 1
  jmp .L2330x
  .L2329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L2330:
  test rax, rax
  je .L2331
  .L2330x:
  mov rax, 1
  jmp .L2332x
  .L2331:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L2332:
  test rax, rax
  je .L2333
  .L2332x:
  mov rax, 1
  jmp .L2334
  .L2333:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L2334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandReads
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandReads:
  mov rax, 8162
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2335:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 2
  jne .L2336
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L2336:
  cmp qword ptr [rbp-40], 0
  jne .L2338
  .L2336x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L2338:
  mov rax, 0
  .L2339:
  .L2337:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains:
  mov rax, 8163
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 1472
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L2340:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2341
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L2343
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L2345
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L2347
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L2349
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L2351
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 23
  jne .L2353
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L2355
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L2357
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 20
  jne .L2359
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L2361
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 25
  jne .L2363
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call rt_str_eq
  test rax, rax
  je .L2365
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L2367
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L2369
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 23
  jne .L2371
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-496], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call rt_str_eq
  test rax, rax
  je .L2373
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 1
  jne .L2375
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 1
  jne .L2377
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov qword ptr [rbp-536], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L2379
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 0
  jne .L2381
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 0
  jne .L2383
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2385
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-664], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, rax
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2386
  .L2385:
  mov rax, 0
  .L2386:
  test rax, rax
  je .L2387
  .L2386x:
  mov rdi, [rbp-288]
  mov rsi, [rbp-368]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2388
  .L2387:
  mov rax, 0
  .L2388:
  test rax, rax
  je .L2389
  .L2388x:
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-480]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2390
  .L2389:
  mov rax, 0
  .L2390:
  test rax, rax
  je .L2391
  .L2390x:
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2392
  .L2391:
  mov rax, 0
  .L2392:
  test rax, rax
  je .L2393
  .L2392x:
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  jmp .L2394
  .L2393:
  mov rax, 0
  .L2394:
  test rax, rax
  je .L2395
  .L2394x:
  mov rdi, [rbp-288]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_isScratchReg
  jmp .L2396
  .L2395:
  mov rax, 0
  .L2396:
  test rax, rax
  je .L2397
  .L2396x:
  mov rdi, [rbp-144]
  mov rsi, [rbp-288]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  mov qword ptr [rbp-680], 0
  call vuna_Core_x46_not
  jmp .L2398
  .L2397:
  mov rax, 0
  .L2398:
  test rax, rax
  je .L2399
  .L2398x:
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_setsFlagsOp
  jmp .L2400
  .L2399:
  mov rax, 0
  .L2400:
  test rax, rax
  je .L2401
  .L2400x:
  mov rdi, [rbp-144]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_operandReads
  mov qword ptr [rbp-688], rax
  mov rdi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Core_x46_not
  jmp .L2402
  .L2401:
  mov rax, 0
  .L2402:
  test rax, rax
  je .L2403
  .L2402x:
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-712], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-752], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-808], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-864], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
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
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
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
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  jmp .L2404
  .L2403:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2404:
  jmp .L2384
  .L2383:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2384:
  jmp .L2382
  .L2381:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2382:
  jmp .L2380
  .L2379:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2380:
  jmp .L2378
  .L2377:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2378:
  jmp .L2376
  .L2375:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2376:
  jmp .L2374
  .L2373:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2374:
  jmp .L2372
  .L2371:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2372:
  jmp .L2370
  .L2369:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2370:
  jmp .L2368
  .L2367:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2368:
  jmp .L2366
  .L2365:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2366:
  jmp .L2364
  .L2363:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2364:
  jmp .L2362
  .L2361:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2362:
  jmp .L2360
  .L2359:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2360:
  jmp .L2358
  .L2357:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2358:
  jmp .L2356
  .L2355:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2356:
  jmp .L2354
  .L2353:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2354:
  jmp .L2352
  .L2351:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2352:
  jmp .L2350
  .L2349:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2350:
  jmp .L2348
  .L2347:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1416], rax
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2348:
  jmp .L2346
  .L2345:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2346:
  jmp .L2344
  .L2343:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2344:
  jmp .L2342
  .L2341:
  cmp qword ptr [rbp-32], 0
  jne .L2405
  .L2341x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2406
  .L2405:
  call rt_trap_impossible
  .L2406:
  .L2342:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroFlagOp
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroFlagOp:
  mov rax, 8164
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2407:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L2408
  mov rax, 1
  jmp .L2409x
  .L2408:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L2409:
  test rax, rax
  je .L2410
  .L2409x:
  mov rax, 1
  jmp .L2411x
  .L2410:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L2411:
  test rax, rax
  je .L2412
  .L2411x:
  mov rax, 1
  jmp .L2413x
  .L2412:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L2413:
  test rax, rax
  je .L2414
  .L2413x:
  mov rax, 1
  jmp .L2415x
  .L2414:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L2415:
  test rax, rax
  je .L2416
  .L2415x:
  mov rax, 1
  jmp .L2417x
  .L2416:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L2417:
  test rax, rax
  je .L2418
  .L2417x:
  mov rax, 1
  jmp .L2419
  .L2418:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L2419:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prevFlagsHere
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prevFlagsHere:
  mov rax, 8165
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2420:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L2421
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 22
  jne .L2423
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2425
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroFlagOp
  .L2425:
  mov rax, 0
  .L2426:
  jmp .L2424
  .L2423:
  cmp qword ptr [rbp-64], 23
  jne .L2427
  .L2423x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-112]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2429
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_zeroFlagOp
  .L2429:
  mov rax, 0
  .L2430:
  jmp .L2428
  .L2427:
  mov rax, 0
  .L2428:
  .L2424:
  jmp .L2422
  .L2421:
  cmp qword ptr [rbp-40], 0
  jne .L2431
  .L2421x:
  mov rax, 0
  jmp .L2432
  .L2431:
  call rt_trap_impossible
  .L2432:
  .L2422:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_signFlagCond
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_signFlagCond:
  mov rax, 8166
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2433:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L2434
  mov rax, 1
  jmp .L2435x
  .L2434:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L2435:
  test rax, rax
  je .L2436
  .L2435x:
  mov rax, 1
  jmp .L2437x
  .L2436:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L2437:
  test rax, rax
  je .L2438
  .L2437x:
  mov rax, 1
  jmp .L2439x
  .L2438:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L2439:
  test rax, rax
  je .L2440
  .L2439x:
  mov rax, 1
  jmp .L2441x
  .L2440:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L2441:
  test rax, rax
  je .L2442
  .L2441x:
  mov rax, 1
  jmp .L2443x
  .L2442:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L2443:
  test rax, rax
  je .L2444
  .L2443x:
  mov rax, 1
  jmp .L2445x
  .L2444:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L2445:
  test rax, rax
  je .L2446
  .L2445x:
  mov rax, 1
  jmp .L2447x
  .L2446:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L2447:
  test rax, rax
  je .L2448
  .L2447x:
  mov rax, 1
  jmp .L2449x
  .L2448:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L2449:
  test rax, rax
  je .L2450
  .L2449x:
  mov rax, 1
  jmp .L2451
  .L2450:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L2451:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_signFlagJump
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_signFlagJump:
  mov rax, 8167
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2452:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 38
  jne .L2453
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_signFlagCond
  .L2453:
  mov rax, 0
  .L2454:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_testGo
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_testGo:
  mov rax, 8168
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2455:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L2456
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 26
  jne .L2458
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L2460
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_prevFlagsHere
  jmp .L2461
  .L2460:
  mov rax, 0
  .L2461:
  test rax, rax
  je .L2462
  .L2461x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L2464
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_signFlagJump
  test rax, rax
  je .L2466
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L2455
  .L2466:
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_testGo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2467:
  jmp .L2465
  .L2464:
  cmp qword ptr [rbp-104], 0
  jne .L2468
  .L2464x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L2455
  .L2468:
  call rt_trap_impossible
  .L2469:
  .L2465:
  jmp .L2463
  .L2462:
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_testGo
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2463:
  jmp .L2459
  .L2458:
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_testGo
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2459:
  jmp .L2457
  .L2456:
  cmp qword ptr [rbp-40], 0
  jne .L2470
  .L2456x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2471
  .L2470:
  call rt_trap_impossible
  .L2471:
  .L2457:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropRedundantTests
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropRedundantTests:
  mov rax, 8169
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2472:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_testGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_optimizeDispatch_lam2476
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_optimizeDispatch_lam2476:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_labelRefCount
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock
vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock
.globl vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_optimizeDispatch
vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_optimizeDispatch:
  mov rax, 8170
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2473:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldConstCopies
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_hoistLoopConsts
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldSelectPass
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectDisps
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectGuards
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L2474
  mov rax, [rbp-40]
  jmp .L2475
  .L2474:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_collectTables
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_safeArmLabels
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_optimizeDispatch_lam2476]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Regs_x46_addFallLabelToBlock_2]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L2477
  mov rsi, [rbp-160]
  mov rdi, [rbp-152]
  mov r11, [rdi]
  call r11
  jmp .L2478
  .L2477:
  sub rsp, 8
  mov rax, [rbp-160]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-152]
  call rt_apply
  add rsp, 16
  .L2478:
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitBlocks
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_deadStateRegs
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-248], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, [rbp-216]
  mov rcx, [rbp-224]
  mov r8, [rbp-232]
  mov r9, [rbp-240]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_threadBlocks
  add rsp, 16
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_splitBlocks
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateGuardBlocks
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_rotateSelfLoops
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropDeadFlagWrites
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_dropRedundantTests
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivChains
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_foldDivSignChains
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Regs_x46_alignSmallLoops
  .L2475:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
