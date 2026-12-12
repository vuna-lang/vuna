.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 33
  .ascii "Vunac.Frontend.AstView.modHeadOf\000"
.Llit_1:
  .quad 32
  .ascii "Vunac.Frontend.AstView.importOf\000"
.Llit_2:
  .quad 32
  .ascii "Vunac.Frontend.AstView.fixityOf\000"
.Llit_3:
  .quad 30
  .ascii "Vunac.Frontend.AstView.declOf\000"
.Llit_4:
  .quad 35
  .ascii "Vunac.Frontend.AstView.macroDeclOf\000"
.Llit_5:
  .quad 32
  .ascii "Vunac.Frontend.AstView.exportOf\000"
.Llit_6:
  .quad 33
  .ascii "Vunac.Frontend.AstView.opacityOf\000"
.Llit_7:
  .quad 35
  .ascii "Vunac.Frontend.AstView.reexportsOf\000"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L3
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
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
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_importOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_importOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L6
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 2
  jne .L8
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L9
  .L8:
  cmp qword ptr [rbp-64], 1
  jne .L10
  .L8x:
  mov rdx, [rbp-56]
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
  jmp .L11
  .L10:
  lea rax, [rip + rt_zero_ctor]
  .L11:
  .L9:
  jmp .L7
  .L6:
  lea rax, [rip + rt_zero_ctor]
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_fixityOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_fixityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L13
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 5
  jne .L15
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L16
  .L15:
  lea rax, [rip + rt_zero_ctor]
  .L16:
  jmp .L14
  .L13:
  lea rax, [rip + rt_zero_ctor]
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_declOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_declOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L17:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L18
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 7
  jne .L20
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L21
  .L20:
  lea rax, [rip + rt_zero_ctor]
  .L21:
  jmp .L19
  .L18:
  lea rax, [rip + rt_zero_ctor]
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L22:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L23
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 6
  jne .L25
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L26
  .L25:
  lea rax, [rip + rt_zero_ctor]
  .L26:
  jmp .L24
  .L23:
  lea rax, [rip + rt_zero_ctor]
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_exportOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_exportOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L28
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 7
  jne .L30
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+24]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L32
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L33
  .L32:
  lea rax, [rip + rt_zero_ctor]
  .L33:
  jmp .L31
  .L30:
  lea rax, [rip + rt_zero_ctor]
  .L31:
  jmp .L29
  .L28:
  lea rax, [rip + rt_zero_ctor]
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_opacityOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_opacityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L34:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L35
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 7
  jne .L37
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L39
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L40
  .L39:
  lea rax, [rip + rt_zero_ctor]
  .L40:
  jmp .L38
  .L37:
  lea rax, [rip + rt_zero_ctor]
  .L38:
  jmp .L36
  .L35:
  lea rax, [rip + rt_zero_ctor]
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf
vuna_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L41:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeSem
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L42
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L44
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L45
  .L44:
  cmp qword ptr [rbp-64], 2
  jne .L46
  .L44x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L47
  .L46:
  lea rax, [rip + rt_zero_ctor]
  .L47:
  .L45:
  jmp .L43
  .L42:
  lea rax, [rip + rt_zero_ctor]
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_importOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_importOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_importOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_fixityOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_fixityOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_fixityOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_declOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_declOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_declOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_exportOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_exportOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_exportOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf
.globl vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_opacityOf
vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_opacityOf:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Frontend_x46_AstView_x46_opacityOf
.globl vuna_Vunac_x46_Frontend_x46_AstView_x46_ofTree
vuna_Vunac_x46_Frontend_x46_AstView_x46_ofTree:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L48:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Cst_x46_nodeChildren
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_modHeadOf_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_firstJust
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_importOf_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_fixityOf_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_macroDeclOf_1]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_declOf_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_exportOf_1]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_reexportsOf_1]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_AstView_x46_opacityOf_1]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_mapMaybe
  mov qword ptr [rbp-224], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
