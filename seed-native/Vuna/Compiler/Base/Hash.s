.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii ","
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestInt_lam1
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestInt_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  imul rax, 1000003
  add rax, rdx
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestInt
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestInt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestInt_lam1_2]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-48], rax
  mov rax, 4611686018427387903
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bits_x46_band
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaInit
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaInit:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov rax, 1779033703
  mov qword ptr [rbp-16], rax
  mov rax, 3144134277
  mov qword ptr [rbp-24], rax
  mov rax, 1013904242
  mov qword ptr [rbp-32], rax
  mov rax, 2773480762
  mov qword ptr [rbp-40], rax
  mov rax, 1359893119
  mov qword ptr [rbp-48], rax
  mov rax, 2600822924
  mov qword ptr [rbp-56], rax
  mov rax, 528734635
  mov qword ptr [rbp-64], rax
  mov rax, 1541459225
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK:
  push rbp
  mov rbp, rsp
  sub rsp, 1552
  mov qword ptr [rbp-8], 0
  mov rax, 1116352408
  mov qword ptr [rbp-16], rax
  mov rax, 1899447441
  mov qword ptr [rbp-24], rax
  mov rax, 3049323471
  mov qword ptr [rbp-32], rax
  mov rax, 3921009573
  mov qword ptr [rbp-40], rax
  mov rax, 961987163
  mov qword ptr [rbp-48], rax
  mov rax, 1508970993
  mov qword ptr [rbp-56], rax
  mov rax, 2453635748
  mov qword ptr [rbp-64], rax
  mov rax, 2870763221
  mov qword ptr [rbp-72], rax
  mov rax, 3624381080
  mov qword ptr [rbp-80], rax
  mov rax, 310598401
  mov qword ptr [rbp-88], rax
  mov rax, 607225278
  mov qword ptr [rbp-96], rax
  mov rax, 1426881987
  mov qword ptr [rbp-104], rax
  mov rax, 1925078388
  mov qword ptr [rbp-112], rax
  mov rax, 2162078206
  mov qword ptr [rbp-120], rax
  mov rax, 2614888103
  mov qword ptr [rbp-128], rax
  mov rax, 3248222580
  mov qword ptr [rbp-136], rax
  mov rax, 3835390401
  mov qword ptr [rbp-144], rax
  mov rax, 4022224774
  mov qword ptr [rbp-152], rax
  mov rax, 264347078
  mov qword ptr [rbp-160], rax
  mov rax, 604807628
  mov qword ptr [rbp-168], rax
  mov rax, 770255983
  mov qword ptr [rbp-176], rax
  mov rax, 1249150122
  mov qword ptr [rbp-184], rax
  mov rax, 1555081692
  mov qword ptr [rbp-192], rax
  mov rax, 1996064986
  mov qword ptr [rbp-200], rax
  mov rax, 2554220882
  mov qword ptr [rbp-208], rax
  mov rax, 2821834349
  mov qword ptr [rbp-216], rax
  mov rax, 2952996808
  mov qword ptr [rbp-224], rax
  mov rax, 3210313671
  mov qword ptr [rbp-232], rax
  mov rax, 3336571891
  mov qword ptr [rbp-240], rax
  mov rax, 3584528711
  mov qword ptr [rbp-248], rax
  mov rax, 113926993
  mov qword ptr [rbp-256], rax
  mov rax, 338241895
  mov qword ptr [rbp-264], rax
  mov rax, 666307205
  mov qword ptr [rbp-272], rax
  mov rax, 773529912
  mov qword ptr [rbp-280], rax
  mov rax, 1294757372
  mov qword ptr [rbp-288], rax
  mov rax, 1396182291
  mov qword ptr [rbp-296], rax
  mov rax, 1695183700
  mov qword ptr [rbp-304], rax
  mov rax, 1986661051
  mov qword ptr [rbp-312], rax
  mov rax, 2177026350
  mov qword ptr [rbp-320], rax
  mov rax, 2456956037
  mov qword ptr [rbp-328], rax
  mov rax, 2730485921
  mov qword ptr [rbp-336], rax
  mov rax, 2820302411
  mov qword ptr [rbp-344], rax
  mov rax, 3259730800
  mov qword ptr [rbp-352], rax
  mov rax, 3345764771
  mov qword ptr [rbp-360], rax
  mov rax, 3516065817
  mov qword ptr [rbp-368], rax
  mov rax, 3600352804
  mov qword ptr [rbp-376], rax
  mov rax, 4094571909
  mov qword ptr [rbp-384], rax
  mov rax, 275423344
  mov qword ptr [rbp-392], rax
  mov rax, 430227734
  mov qword ptr [rbp-400], rax
  mov rax, 506948616
  mov qword ptr [rbp-408], rax
  mov rax, 659060556
  mov qword ptr [rbp-416], rax
  mov rax, 883997877
  mov qword ptr [rbp-424], rax
  mov rax, 958139571
  mov qword ptr [rbp-432], rax
  mov rax, 1322822218
  mov qword ptr [rbp-440], rax
  mov rax, 1537002063
  mov qword ptr [rbp-448], rax
  mov rax, 1747873779
  mov qword ptr [rbp-456], rax
  mov rax, 1955562222
  mov qword ptr [rbp-464], rax
  mov rax, 2024104815
  mov qword ptr [rbp-472], rax
  mov rax, 2227730452
  mov qword ptr [rbp-480], rax
  mov rax, 2361852424
  mov qword ptr [rbp-488], rax
  mov rax, 2428436474
  mov qword ptr [rbp-496], rax
  mov rax, 2756734187
  mov qword ptr [rbp-504], rax
  mov rax, 3204031479
  mov qword ptr [rbp-512], rax
  mov rax, 3329325298
  mov qword ptr [rbp-520], rax
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-744], rdx
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-760], rdx
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-824], rdx
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1016], rdx
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc32
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1192], rdx
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1208], rdx
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1304], rdx
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1352], rdx
  call rt_alloc32
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1384], rdx
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1400], rdx
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1448], rdx
  call rt_alloc32
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1464], rdx
  call rt_alloc32
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1480], rdx
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1496], rdx
  call rt_alloc32
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1496]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1512], rdx
  call rt_alloc32
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1528], rdx
  call rt_alloc32
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1544], rdx
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK0
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK0:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, 16
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK1
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK1:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 16
  mov qword ptr [rbp-16], rax
  mov rdi, 16
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK2
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 16
  mov qword ptr [rbp-16], rax
  mov rdi, 32
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK3
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK3:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 16
  mov qword ptr [rbp-16], rax
  mov rdi, 48
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L2:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_Bits_x46_shr32
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_Bits_x46_shl32
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bits_x46_bor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L3:
  mov rdi, rbx
  mov rsi, 7
  mov rdx, 25
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-24], rax
  mov rdi, rbx
  mov rsi, 18
  mov rdx, 14
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-32], rax
  mov rdi, rbx
  mov rsi, 3
  call vuna_Base_x46_Data_x46_Bits_x46_shr32
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bxor
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Bits_x46_bxor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L4:
  mov rdi, rbx
  mov rsi, 17
  mov rdx, 15
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-24], rax
  mov rdi, rbx
  mov rsi, 19
  mov rdx, 13
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-32], rax
  mov rdi, rbx
  mov rsi, 10
  call vuna_Base_x46_Data_x46_Bits_x46_shr32
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bxor
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Bits_x46_bxor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_bigSigma0
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_bigSigma0:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L5:
  mov rdi, rbx
  mov rsi, 2
  mov rdx, 30
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-24], rax
  mov rdi, rbx
  mov rsi, 13
  mov rdx, 19
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-32], rax
  mov rdi, rbx
  mov rsi, 22
  mov rdx, 10
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bxor
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Bits_x46_bxor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_bigSigma1
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_bigSigma1:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L6:
  mov rdi, rbx
  mov rsi, 6
  mov rdx, 26
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-24], rax
  mov rdi, rbx
  mov rsi, 11
  mov rdx, 21
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-32], rax
  mov rdi, rbx
  mov rsi, 25
  mov rdx, 7
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rotrC
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bxor
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_Bits_x46_bxor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_expand16
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_expand16:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1952
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L8
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L10
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L12
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L14
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L16
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L18
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L20
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L22
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L24
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L26
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L28
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L30
  mov rdx, [rbp-376]
  mov r15, [rdx+8]
  mov rdx, [rbp-376]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 1
  jne .L32
  mov rdx, [rbp-408]
  mov r14, [rdx+8]
  mov rdx, [rbp-408]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L34
  mov rdx, [rbp-440]
  mov r13, [rdx+8]
  mov rdx, [rbp-440]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L36
  mov rdx, [rbp-472]
  mov r12, [rdx+8]
  mov rdx, [rbp-472]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L38
  mov rdx, [rbp-504]
  mov rbx, [rdx+8]
  mov rdx, [rbp-504]
  mov rax, [rdx+16]
  mov rdi, r12
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-584], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-648], rax
  mov r11, r15
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-640]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-704], rax
  mov r11, r14
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-720]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-696]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-760], rax
  mov r11, r13
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-776]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-752]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-816], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-808]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-872], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-888]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-864]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-296]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-944]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-920]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-984]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-328]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1008]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1000]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-976]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1040]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1064]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1056]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1032]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1096]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1112], rax
  mov rdi, r15
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1120]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1088]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1168], rax
  mov rdi, r14
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1176], rax
  mov r11, r15
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1144]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1224], rax
  mov rdi, r13
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1232], rax
  mov r11, r14
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1200]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1264]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1280], rax
  mov rdi, r12
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1288], rax
  mov r11, r13
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1256]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1320]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1336], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1344], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1336]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1312]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1376]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-584]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1400], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1392]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1552], rax
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1568], rdx
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1552]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1544]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc32
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1616], rdx
  call rt_alloc32
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1528]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1632], rdx
  call rt_alloc32
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1648], rdx
  call rt_alloc32
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1664], rdx
  call rt_alloc32
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1664]
  mov rdx, [rbp-1672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1680], rdx
  call rt_alloc32
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1496]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1680]
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1696], rdx
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1712], rdx
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc32
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1464]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1760], rdx
  call rt_alloc32
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1760]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1776], rdx
  call rt_alloc32
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1448]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1776]
  mov rdx, [rbp-1784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1792], rdx
  call rt_alloc32
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1440]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1808], rdx
  call rt_alloc32
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1808]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L39
  .L38:
  call rt_alloc16
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L39:
  jmp .L37
  .L36:
  call rt_alloc16
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L37:
  jmp .L35
  .L34:
  call rt_alloc16
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L35:
  jmp .L33
  .L32:
  call rt_alloc16
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L33:
  jmp .L31
  .L30:
  call rt_alloc16
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L31:
  jmp .L29
  .L28:
  call rt_alloc16
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L29:
  jmp .L27
  .L26:
  call rt_alloc16
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L27:
  jmp .L25
  .L24:
  call rt_alloc16
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L25:
  jmp .L23
  .L22:
  call rt_alloc16
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L23:
  jmp .L21
  .L20:
  call rt_alloc16
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L21:
  jmp .L19
  .L18:
  call rt_alloc16
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L19:
  jmp .L17
  .L16:
  call rt_alloc16
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L17:
  jmp .L15
  .L14:
  call rt_alloc16
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L15:
  jmp .L13
  .L12:
  call rt_alloc16
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L13:
  jmp .L11
  .L10:
  call rt_alloc16
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L11:
  jmp .L9
  .L8:
  call rt_alloc16
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L9:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_ch32
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_ch32:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L40:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_Bits_x46_band
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Bits_x46_bnot
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_band
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bits_x46_bxor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_maj32
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_maj32:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L41:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_Bits_x46_band
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_Bits_x46_band
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_Bits_x46_band
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bxor
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bits_x46_bxor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov r15, rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  mov r14, r9
  mov r13, [rbp+64]
  mov rax, [rbp+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+88]
  mov qword ptr [rbp-88], rax
  .L42:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L43
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L45
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_bigSigma1
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-176], rax
  mov rdi, rbx
  mov rsi, r14
  mov rdx, r13
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_ch32
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-224], rax
  mov rdi, r12
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_bigSigma0
  mov qword ptr [rbp-232], rax
  mov rdi, r12
  mov rsi, [rbp-24]
  mov rdx, r15
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_maj32
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov qword ptr [rbp-280], r15
  mov rdi, [rbp-40]
  mov rsi, [rbp-224]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-288], rax
  mov r11, rbx
  mov r10, r14
  mov qword ptr [rbp-72], r13
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-88], rax
  mov r12, [rbp-256]
  mov rax, [rbp-264]
  mov qword ptr [rbp-24], rax
  mov r15, [rbp-272]
  mov rax, [rbp-280]
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-288]
  mov r14, r11
  mov r13, r10
  jmp .L42
  .L45:
  cmp qword ptr [rbp-136], 0
  jne .L47
  .L45x:
  mov qword ptr [rbp-312], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], r15
  mov rax, [rbp-40]
  mov qword ptr [rbp-336], rax
  mov qword ptr [rbp-344], rbx
  mov qword ptr [rbp-352], r14
  mov qword ptr [rbp-360], r13
  mov rax, [rbp-72]
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r13
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r14
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rbx
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r15
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r12
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  jmp .L48
  .L47:
  call rt_trap_impossible
  .L48:
  .L46:
  jmp .L44
  .L43:
  cmp qword ptr [rbp-104], 0
  jne .L49
  .L43x:
  mov qword ptr [rbp-512], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov qword ptr [rbp-528], r15
  mov rax, [rbp-40]
  mov qword ptr [rbp-536], rax
  mov qword ptr [rbp-544], rbx
  mov qword ptr [rbp-552], r14
  mov qword ptr [rbp-560], r13
  mov rax, [rbp-72]
  mov qword ptr [rbp-568], rax
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r13
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r14
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rbx
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r15
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, r12
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L50
  .L49:
  call rt_trap_impossible
  .L50:
  .L44:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16Next
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16Next:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L52
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L54
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L56
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L58
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L60
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L62
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L64
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L66
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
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
  mov rcx, [rbp-320]
  mov r8, [rbp-328]
  mov r9, [rbp-336]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16
  add rsp, 32
  jmp .L67
  .L66:
  mov rax, [rbp-16]
  .L67:
  jmp .L65
  .L64:
  mov rax, [rbp-16]
  .L65:
  jmp .L63
  .L62:
  mov rax, [rbp-16]
  .L63:
  jmp .L61
  .L60:
  mov rax, [rbp-16]
  .L61:
  jmp .L59
  .L58:
  mov rax, [rbp-16]
  .L59:
  jmp .L57
  .L56:
  mov rax, [rbp-16]
  .L57:
  jmp .L55
  .L54:
  mov rax, [rbp-16]
  .L55:
  jmp .L53
  .L52:
  mov rax, [rbp-16]
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_compress
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_compress:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L69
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
  jne .L71
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L73
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L75
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L77
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L79
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L81
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L83
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_expand16
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_expand16
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_expand16
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK0]
  push rax
  mov rax, [rbp-376]
  push rax
  mov rax, [rbp-368]
  push rax
  mov rax, [rbp-360]
  push rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov rdx, [rbp-328]
  mov rcx, [rbp-336]
  mov r8, [rbp-344]
  mov r9, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16
  add rsp, 32
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  mov rsi, [rbp-288]
  mov rdx, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK1]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16Next
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov rsi, [rbp-296]
  mov rdx, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK2]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16Next
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov rsi, [rbp-304]
  mov rdx, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaK3]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_rounds16Next
  .L83:
  mov rax, [rbp-16]
  .L84:
  jmp .L82
  .L81:
  mov rax, [rbp-16]
  .L82:
  jmp .L80
  .L79:
  mov rax, [rbp-16]
  .L80:
  jmp .L78
  .L77:
  mov rax, [rbp-16]
  .L78:
  jmp .L76
  .L75:
  mov rax, [rbp-16]
  .L76:
  jmp .L74
  .L73:
  mov rax, [rbp-16]
  .L74:
  jmp .L72
  .L71:
  mov rax, [rbp-16]
  .L72:
  jmp .L70
  .L69:
  mov rax, [rbp-16]
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_zipAdd
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_zipAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L86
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
  jne .L88
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L90
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L92
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L94
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L96
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L98
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L100
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L102
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L104
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L106
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L108
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-384]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 1
  jne .L110
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 1
  jne .L112
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-448]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L114
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-480]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 1
  jne .L116
  mov rdx, [rbp-512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-512]
  mov rax, [rdx+16]
  mov rdi, [rbp-48]
  mov rsi, [rbp-304]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-336]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-368]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-400]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-432]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-464]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-496]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-528]
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-600], rax
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L117
  .L116:
  mov rax, [rbp-16]
  .L117:
  jmp .L115
  .L114:
  mov rax, [rbp-16]
  .L115:
  jmp .L113
  .L112:
  mov rax, [rbp-16]
  .L113:
  jmp .L111
  .L110:
  mov rax, [rbp-16]
  .L111:
  jmp .L109
  .L108:
  mov rax, [rbp-16]
  .L109:
  jmp .L107
  .L106:
  mov rax, [rbp-16]
  .L107:
  jmp .L105
  .L104:
  mov rax, [rbp-16]
  .L105:
  jmp .L103
  .L102:
  mov rax, [rbp-16]
  .L103:
  jmp .L101
  .L100:
  mov rax, [rbp-16]
  .L101:
  jmp .L99
  .L98:
  mov rax, [rbp-16]
  .L99:
  jmp .L97
  .L96:
  mov rax, [rbp-16]
  .L97:
  jmp .L95
  .L94:
  mov rax, [rbp-16]
  .L95:
  jmp .L93
  .L92:
  mov rax, [rbp-16]
  .L93:
  jmp .L91
  .L90:
  mov rax, [rbp-16]
  .L91:
  jmp .L89
  .L88:
  mov rax, [rbp-16]
  .L89:
  jmp .L87
  .L86:
  mov rax, [rbp-16]
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedLen
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedLen:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L118:
  mov rax, rdi
  add rax, 1
  mov r11, rdi
  add r11, 1
  lea r10, [r11+r11*1+126]
  shl r11, 1
  cmovns r10, r11
  sar r10, 7
  imul r10, 64
  sub rax, r10
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-24], rax
  cmp rax, 56
  jg .L119
  mov rax, rdi
  add rax, 1
  mov r11, 56
  mov r10, [rbp-24]
  sub r11, r10
  add rax, r11
  add rax, 8
  shl rax, 1
  sar rax, 1
  jmp .L120
  .L119:
  mov rax, rdi
  add rax, 1
  mov r11, 120
  mov r10, [rbp-24]
  sub r11, r10
  add rax, r11
  add rax, 8
  shl rax, 1
  sar rax, 1
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedByte
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedByte:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L121:
  cmp rbx, r12
  jge .L122
  .L121x:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L124
  cmp r11, r10
  jge .L124
  movzx rax, byte ptr [rax+r11+8]
  jmp .L125
  .L124:
  mov rax, -1
  .L125:
  jmp .L123
  .L122:
  cmp rbx, r12
  jne .L126
  .L122x:
  mov rax, 128
  jmp .L127
  .L126:
  xor rax, rax
  mov r11, rbx
  mov r10, [rbp-32]
  mov r8, 8
  sub r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  setl al
  test rax, rax
  je .L128
  mov rax, 0
  jmp .L129
  .L128:
  mov rax, r12
  imul rax, 8
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 8
  mov r11, 7
  mov r10, rbx
  mov r8, [rbp-32]
  mov r9, 8
  sub r8, r9
  sub r10, r8
  sub r11, r10
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_shr
  mov qword ptr [rbp-64], rax
  mov rax, 255
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_Bits_x46_band
  .L129:
  .L127:
  .L123:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L130:
  mov rax, [rbp-40]
  imul rax, 64
  mov r11, [rbp-48]
  imul r11, 4
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov rbx, rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  add rax, 3
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-64]
  mov rsi, 24
  call vuna_Base_x46_Data_x46_Bits_x46_shl32
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-104]
  mov rsi, 16
  call vuna_Base_x46_Data_x46_Bits_x46_shl32
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bor
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  mov rsi, 8
  call vuna_Base_x46_Data_x46_Bits_x46_shl32
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bor
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_Bits_x46_bor
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_chunkWordsString
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_chunkWordsString:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov r12, rdx
  mov rbx, rcx
  .L131:
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 1
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 2
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 3
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 4
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 5
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 6
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 7
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 8
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 9
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 10
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 11
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 12
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 13
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 14
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 15
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_blocksGo
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_blocksGo:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r14, rsi
  mov r13, rdx
  mov r12, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  .L132:
  jmp .L134
  .L133:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], r14
  mov qword ptr [rbp-80], r13
  sub r12, 1
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov r11, r14
  mov r10, r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_chunkWordsString
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_compress
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_zipAdd
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-16], rax
  mov r14, [rbp-72]
  mov r13, [rbp-80]
  mov rax, [rbp-88]
  mov rbx, rax
  .L134:
  test r12, r12
  jg .L133
  .L134x:
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sha256OfString
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sha256OfString:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L135:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_paddedLen
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  test rax, rax
  lea r11, [rax+63]
  cmovns r11, rax
  sar r11, 6
  mov qword ptr [rbp-64], r11
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_shaInit]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, r11
  mov r8, [rbp-72]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_blocksGo
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L136:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_sha256OfString
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestIntOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestIntOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L137:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestInt
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashGo
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashGo:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r15, rsi
  mov r14, rdx
  mov r13, rcx
  mov r12, r8
  mov rbx, r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  .L138:
  mov rax, [rbp-16]
  test rax, rax
  jg .L139
  mov rax, r14
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, r13
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L140
  .L139:
  mov rax, [rbp-64]
  mov r11, r15
  mov r10, [rax]
  test r11, r11
  jl .L141
  cmp r11, r10
  jge .L141
  movzx rax, byte ptr [rax+r11+8]
  jmp .L142
  .L141:
  mov rax, -1
  .L142:
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-16], rax
  add r15, 1
  imul r14, 131
  mov r11, [rbp-128]
  add r14, r11
  imul r13, 137
  mov r11, [rbp-128]
  add r13, r11
  imul r12, 139
  mov r11, [rbp-128]
  add r12, r11
  imul rbx, 149
  mov r11, [rbp-128]
  add rbx, r11
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  jmp .L138
  .L140:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashOfString
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashOfString:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L143:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, 2
  mov qword ptr [rbp-48], rax
  mov rax, 3
  mov qword ptr [rbp-56], rax
  mov rax, 4
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashGo
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentKey
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L144:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashOfString
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestIntOf
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L145:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_div
  mov qword ptr [rbp-32], rax
  mov rax, 15
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bits_x46_band
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L146:
  cmp rbx, 10
  jge .L147
  .L146x:
  mov rdi, rbx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_from_int
  .L147:
  mov rax, 87
  add rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_strPack
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hex8
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hex8:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L149:
  mov rdi, rbx
  mov rsi, 268435456
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-32], rax
  mov rdi, rbx
  mov rsi, 16777216
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-48], rax
  mov rdi, rbx
  mov rsi, 1048576
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-64], rax
  mov rdi, rbx
  mov rsi, 65536
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-80], rax
  mov rdi, rbx
  mov rsi, 4096
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, 256
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-112], rax
  mov rdi, rbx
  mov rsi, 16
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, 1
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digitAt
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hexDigit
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
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_strConcatMany
.globl vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hex8
vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hex8:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hex8
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L150:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_hex8_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentAddress
vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_contentAddress:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L151:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_prehashOfString
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
.section .note.GNU-stack,"",@progbits
