.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 15
  .ascii "build-meta.json"
.Llit_1:
  .quad 21
  .ascii "vuna-source-closure 1"
.Llit_2:
  .quad 7
  .ascii "<entry>"
.Llit_3:
  .quad 48
  .ascii "Vunac.Driver.Compile.BuildMeta.dependencyHashes\000"
.Llit_4:
  .quad 18
  .ascii "Vunac.Driver.Entry"
.Llit_5:
  .quad 53
  .ascii "Vunac.Driver.Compile.BuildMeta.normalizeManifestLine\000"
.Llit_6:
  .quad 3
  .ascii "../"
.Llit_7:
  .quad 7
  .ascii "\"<dep>\""
.Llit_8:
  .quad 1
  .ascii "\""
.Llit_9:
  .quad 1
  .ascii "\012"
.Llit_10:
  .quad 0
  .ascii ""
.Llit_11:
  .quad 9
  .ascii "manifest:"
.Llit_12:
  .quad 1
  .ascii ":"
.Llit_13:
  .quad 10
  .ascii "/vuna.toml"
.Llit_14:
  .quad 30
  .ascii "Vunac.Driver.Compile.BuildMeta"
.Llit_15:
  .quad 13
  .ascii "dep-identity="
.Llit_16:
  .quad 22
  .ascii " verdict=manifest src="
.Llit_17:
  .quad 48
  .ascii "Vunac.Driver.Compile.BuildMeta.depIdentitiesEff\000"
.Llit_18:
  .quad 1
  .ascii "="
.Llit_19:
  .quad 14
  .ascii "dep-identities"
.Llit_20:
  .quad 44
  .ascii "Vunac.Driver.Compile.BuildMeta.metaPairText\000"
.Llit_21:
  .quad 9
  .ascii "{\"name\":\""
.Llit_22:
  .quad 9
  .ascii "\",\"hash\":"
.Llit_23:
  .quad 1
  .ascii "}"
.Llit_24:
  .quad 44
  .ascii "Vunac.Driver.Compile.BuildMeta.joinJsonList\000"
.Llit_25:
  .quad 1
  .ascii ","
.Llit_26:
  .quad 10
  .ascii "{\"schema\":"
.Llit_27:
  .quad 13
  .ascii ",\"compiler\":\""
.Llit_28:
  .quad 13
  .ascii "\",\"package\":\""
.Llit_29:
  .quad 11
  .ascii "\",\"entry\":\""
.Llit_30:
  .quad 11
  .ascii "\",\"linked\":"
.Llit_31:
  .quad 11
  .ascii ",\"target\":\""
.Llit_32:
  .quad 8
  .ascii "\",\"opt\":"
.Llit_33:
  .quad 11
  .ascii ",\"wasmOpt\":"
.Llit_34:
  .quad 11
  .ascii ",\"closure\":"
.Llit_35:
  .quad 12
  .ascii ",\"manifest\":"
.Llit_36:
  .quad 12
  .ascii ",\"sources\":["
.Llit_37:
  .quad 18
  .ascii "],\"dependencies\":["
.Llit_38:
  .quad 3
  .ascii "]}\012"
.Llit_39:
  .quad 4
  .ascii "true"
.Llit_40:
  .quad 5
  .ascii "false"
.Llit_41:
  .quad 1
  .ascii "/"
.section .text
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaSchema
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaSchema:
  mov rax, 4
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaFileName
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaFileName:
  lea rax, [rip + .Llit_0]
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closurePairOf
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closurePairOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam3
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam3:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Core_x46__x60__x61__x36_s9506
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam4
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam4:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam2
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam2:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closurePairOf_1]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam3_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Sort_x46_sortBy
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam4]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam6
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam6:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L7
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L8
  .L7:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam5
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam5:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam6]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L9
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L10
  .L9:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-72]
  mov rcx, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_scanRootsEff
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam2_1]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_lam5]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureDomain
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureDomain:
  lea rax, [rip + .Llit_1]
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureKeyOf
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureKeyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L11:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encList_3]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encPair_4]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encStr_2]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Base_x46_Encoding_x46_encInt_2]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L12
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L13
  .L12:
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L13:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L14
  mov rsi, [rbp-72]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L15
  .L14:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L15:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L16
  mov rsi, [rbp-32]
  mov rdx, [rbp-80]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L17
  .L16:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L17:
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureDomain]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Encoding_x46_encTop
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Hash_x46_contentKey
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam20
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam20:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam19
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam19:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureKeyOf
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam20]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam22
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam22:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L23
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L24
  .L23:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam21
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam21:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam22]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L25
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L26
  .L25:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam19_1]
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash_lam21]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam29
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam29:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam28
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam28:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-24], rax
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_textHash
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam29]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam31
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam31:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L32
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L33
  .L32:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L33:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam30
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam30:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam31]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L34
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L35
  .L34:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L27:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam28_1]
  mov qword ptr [rbp-40], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource_lam30]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf_lam37
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf_lam37:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L36:
  call rt_alloc32
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf_lam37]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextScanRoots
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam43
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam43:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam42
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam42:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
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
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam43]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam45
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam45:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L46
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L47
  .L46:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam44
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam44:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam45]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L48
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L49
  .L48:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L49:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam41
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam41:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_entrySource
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam42]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam44]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam51
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam51:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L52
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L53
  .L52:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam50
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam50:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam51]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L54
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L55
  .L54:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L55:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L38:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L39
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L40
  .L39:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L40:
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Walk_x46_concatMapEff
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam41]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-88], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources_lam50]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam59
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam59:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam64
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam64:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam63
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam63:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam64]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam66
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam66:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L67
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L68
  .L67:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L68:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam65
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam65:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam66]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L69
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L70
  .L69:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam62
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam62:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam63]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam65]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam72
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam72:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x60__x61__x36_s9506
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam73
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam73:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam71
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam71:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam72_2]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Sort_x46_sortBy
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam73]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam75
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam75:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L76
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L77
  .L76:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam74
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam74:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam75]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L78
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L79
  .L78:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L56:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L57
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam59_2]
  jmp .L58
  .L57:
  cmp rbx, 1
  jne .L60
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam62]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Walk_x46_mapEff
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam71_1]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes_lam74]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L61
  .L60:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L61:
  .L58:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_compilerClosureModule
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_compilerClosureModule:
  lea rax, [rip + .Llit_4]
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_normalizeManifestLine
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_normalizeManifestLine:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L80:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L81
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L83
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L85
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L87
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L89
  mov rax, [rbp-112]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-208]
  call rt_str_concat
  mov qword ptr [rbp-208], rax
  mov rsi, [rbp-176]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-208], rax
  jmp .L90
  .L89:
  mov rax, [rbp-16]
  .L90:
  jmp .L88
  .L87:
  mov rax, [rbp-16]
  .L88:
  jmp .L86
  .L85:
  mov rax, [rbp-16]
  .L86:
  jmp .L84
  .L83:
  mov rax, [rbp-16]
  .L84:
  jmp .L82
  .L81:
  mov rax, [rbp-16]
  .L82:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityText
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L91:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_normalizeManifestLine_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_lines
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam96
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam96:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam98
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam98:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam97
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam97:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityText
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_textHash
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam98]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam100
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam100:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L101
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L102
  .L101:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam99
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam99:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam100]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L103
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L104
  .L103:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam93
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam93:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  test rsi, rsi
  je .L94
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
  jmp .L95
  .L94:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam96_2]
  .L95:
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam97]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam99]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam106
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam106:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L107
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L108
  .L107:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam105
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam105:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam106]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L109
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L110
  .L109:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L110:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L92:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootDir
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-64], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam93]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-80], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_lam105]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam115
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam115:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf_3]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_manifestIdentityOf
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam114
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam114:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam115]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam113
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam113:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam114]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rax, 3
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L116
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_rootName
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-96]
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  mov rax, 3
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call rt_log_emit
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rsi, rax
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  .L116:
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rsi, rax
  mov rdi, [rbp-168]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp rt_m_run_eff
  .L117:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam112
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam112:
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
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam113]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam119
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam119:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L120
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L121
  .L120:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L121:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam118
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam118:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam119]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L122
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L123
  .L122:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov rax, rdx
  mov qword ptr [rbp-40], rcx
  .L111:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootHash
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam112]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-64], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_lam118]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff_lam127
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff_lam127:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L124:
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextAllRoots
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L125
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff_lam127_2]
  jmp .L126
  .L125:
  cmp rbx, 1
  jne .L128
  .L125x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depRootIdentityEff_4]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L130
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L131
  .L130:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 32
  .L131:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Walk_x46_mapEff
  .L128:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L129:
  .L126:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_pairText
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_pairText:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L132:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_18]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesHash
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesHash:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L133:
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_pairText_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Loader_x46_ContentAddress_x46_addrOf
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam141
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam141:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam140
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam140:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesHash
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Loader_x46_CompilerId_x46_compilerIdOf
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam141]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam143
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam143:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L144
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L145
  .L144:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam142
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam142:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam143]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L146
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L147
  .L146:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam137
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam137:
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
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_compilerClosureModule]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L138
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_depIdentitiesEff
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam140]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam142]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L139
  .L138:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Loader_x46_CompilerId_x46_compilerTagEff
  .L139:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam149
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam149:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L150
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L151
  .L150:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L151:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam148
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam148:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam149]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L152
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L153
  .L152:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L153:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L134:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_rootSources_2]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L135
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L136
  .L135:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L136:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_ownRootsOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Walk_x46_concatMapEff
  mov qword ptr [rbp-80], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam137]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildIdForEff_lam148]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L154:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-32]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_22]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_joinJsonList
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_joinJsonList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L155:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L156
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
  jne .L158
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L159
  .L158:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_joinJsonList
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L159:
  jmp .L157
  .L156:
  test rbx, rbx
  jne .L160
  .L156x:
  lea rax, [rip + .Llit_10]
  jmp .L161
  .L160:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L161:
  .L157:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam168
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam168:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam165
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam165:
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
  mov qword ptr [rbp-80], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Semantics_x46_manifestSemanticText
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_Scan_x46_textHash
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_baseName
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  test rax, rax
  je .L166
  lea rax, [rip + .Llit_39]
  jmp .L167
  .L166:
  lea rax, [rip + .Llit_40]
  .L167:
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-136], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaSchema]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-80]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_28]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Packages_x46_Pkg_x46_contextPackageName
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_29]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-120]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_30]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-128]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_31]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rsi, [rbp-48]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_32]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-40]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_33]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-56]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_34]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_closureKeyOf
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_35]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_joinJsonList
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_37]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPairText_1]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_joinJsonList
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_38]
  mov rsi, rax
  mov rdi, [rbp-136]
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam168]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam170
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam170:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L171
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L172
  .L171:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L172:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam169
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam169:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam170]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L173
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L174
  .L173:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L174:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam164
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam164:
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Loader_x46_CompilerId_x46_cacheTagEff
  mov qword ptr [rbp-96], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam165]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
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
  mov rax, [rbp-72]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam169]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam176
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam176:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L177
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L178
  .L177:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam175
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam175:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam176]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L179
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L180
  .L179:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L180:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam163
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam163:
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_dependencyHashes
  mov qword ptr [rbp-88], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam164]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam175]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam182
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam182:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L183
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L184
  .L183:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L184:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam181
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam181:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam182]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L185
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L186
  .L185:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L186:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText:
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
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  .L162:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_contextSources
  mov qword ptr [rbp-80], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam163]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+72], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText_lam181]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPathOf
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPathOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_41]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaFileName]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam191
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam191:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam190
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam190:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam191]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam193
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam193:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L194
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L195
  .L194:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L195:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam192
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam192:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam193]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L196
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L197
  .L196:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L197:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam189
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam189:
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
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPathOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsWriteFile
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam190_1]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam192]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam199
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam199:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L200
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L201
  .L200:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L201:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam198
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam198:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam199]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L202
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L203
  .L202:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta:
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
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  .L188:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText
  add rsp, 16
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam189]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-168], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_writeBuildMeta_lam198]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam208
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam208:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam216
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam216:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam215
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam215:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call rt_str_eq
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam216]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam218
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam218:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L219
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L220
  .L219:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L220:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam217
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam217:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam218]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L221
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L222
  .L221:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L222:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam214
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam214:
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
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, [rbp-120]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_buildMetaText
  add rsp, 16
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam215]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam217]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam224
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam224:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L225
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L226
  .L225:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L226:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam223
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam223:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam224]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L227
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L228
  .L227:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L228:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam229
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam229:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam209
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam209:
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rsi
  test rax, rax
  je .L210
  mov rax, rsi
  jmp .L211
  .L210:
  mov rax, 0
  .L211:
  test rax, rax
  je .L212
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsReadFile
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
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam214]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam223]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L213
  .L212:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam229_2]
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam231
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam231:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L232
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L233
  .L232:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L233:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam230
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam230:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam231]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L234
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L235
  .L234:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam205
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam205:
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
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rdi+80]
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-88], rax
  test rax, rax
  je .L206
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  jmp .L207
  .L206:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam208_2]
  .L207:
  mov qword ptr [rbp-96], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam209]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+80], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam230]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam237
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam237:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rsi, rax
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L238
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L239
  .L238:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L239:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam236
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam236:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam237]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L240
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L241
  .L240:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L241:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate
vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate:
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
  .L204:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaPathOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Effect_x46_Fs_x46_fsFileExists
  mov qword ptr [rbp-96], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam205]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+80], rax
  mov qword ptr [rbp-112], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vunac_x46_Driver_x46_Compile_x46_BuildMeta_x46_metaUpToDate_lam236]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
