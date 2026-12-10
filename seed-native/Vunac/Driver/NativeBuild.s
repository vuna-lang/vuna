.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 113
  .ascii "#!/bin/sh\012set -eu\012cd \"$(dirname \"$0\")\"\012OUT=\"\"\012if [ $# -gt 0 ]; then OUT=\"$1\"; fi\012if [ -z \"$OUT\" ]; then OUT=\"bin/"
.Llit_1:
  .quad 44
  .ascii "\"; fi\012mkdir -p \"$(dirname \"$OUT\")\"\012SOURCES=\""
.Llit_2:
  .quad 30
  .ascii "\"\012OBJECTS=\"\"\012COMPILED=0\012TOTAL="
.Llit_3:
  .quad 475
  .ascii "\012for src in $SOURCES; do\012  obj=\"build/$src.o\"\012  hf=\"build/$src.hash\"\012  h=$(cksum < \"$src\")\012  old=\"\"\012  if [ -f \"$hf\" ]; then old=$(cat \"$hf\"); fi\012  if [ -f \"$obj\" ] && [ \"$old\" = \"$h\" ]; then :; else\012    mkdir -p \"$(dirname \"$obj\")\"\012    cc -c -o \"$obj\" \"$src\"\012    printf '%s\\n' \"$h\" > \"$hf\"\012    COMPILED=$((COMPILED + 1))\012  fi\012  OBJECTS=\"$OBJECTS $obj\"\012done\012echo \"native-build: compiled $COMPILED of $TOTAL\"\012cc -static -nostdlib -no-pie -Wl,--build-id=none -o \"$OUT\" $OBJECTS\012"
.Llit_4:
  .quad 1
  .ascii " "
.section .text
.globl vuna_Vunac_x46_Driver_x46_NativeBuild_x46_nativeBuildScript
vuna_Vunac_x46_Driver_x46_NativeBuild_x46_nativeBuildScript:
  mov rax, 8713
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_join
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-48]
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
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
