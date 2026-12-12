.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 25
  .ascii "Vunac.Base.Hash.expand16\000"
.Llit_1:
  .quad 25
  .ascii "Vunac.Base.Hash.rounds16\000"
.Llit_2:
  .quad 29
  .ascii "Vunac.Base.Hash.rounds16Next\000"
.Llit_3:
  .quad 25
  .ascii "Vunac.Base.Hash.compress\000"
.Llit_4:
  .quad 23
  .ascii "Vunac.Base.Hash.zipAdd\000"
.Llit_5:
  .quad 1
  .ascii ","
.section .text
.globl vuna_Vunac_x46_Base_x46_Hash_x46_shaInit
vuna_Vunac_x46_Base_x46_Hash_x46_shaInit:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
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
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_shaK
vuna_Vunac_x46_Base_x46_Hash_x46_shaK:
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
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-560], rdx
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-736], rdx
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-800], rdx
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-848], rdx
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-864], rdx
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-912], rdx
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-944], rdx
  call rt_alloc32
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-960], rdx
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-976], rdx
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-992], rdx
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1040], rdx
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1088], rdx
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1136], rdx
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1152], rdx
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1168], rdx
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1184], rdx
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1232], rdx
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1248], rdx
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1280], rdx
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1296], rdx
  call rt_alloc32
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1312], rdx
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1328], rdx
  call rt_alloc32
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1360], rdx
  call rt_alloc32
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1376], rdx
  call rt_alloc32
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1392], rdx
  call rt_alloc32
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1408], rdx
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1424], rdx
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1504], rdx
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1520], rdx
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_shaK0
vuna_Vunac_x46_Base_x46_Hash_x46_shaK0:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, 16
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vunac_x46_Base_x46_Hash_x46_shaK1
vuna_Vunac_x46_Base_x46_Hash_x46_shaK1:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 16
  mov qword ptr [rbp-16], rax
  mov rdi, 16
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vunac_x46_Base_x46_Hash_x46_shaK2
vuna_Vunac_x46_Base_x46_Hash_x46_shaK2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 16
  mov qword ptr [rbp-16], rax
  mov rdi, 32
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vunac_x46_Base_x46_Hash_x46_shaK3
vuna_Vunac_x46_Base_x46_Hash_x46_shaK3:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, 16
  mov qword ptr [rbp-16], rax
  mov rdi, 48
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_take
.globl vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L0:
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-24], rax
  mov rax, 7
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-40], rax
  mov rdi, rbx
  mov rsi, 25
  call rt_bit_shl
  mov qword ptr [rbp-48], rax
  mov rax, 4294967295
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-80], rax
  mov rax, 18
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, 14
  call rt_bit_shl
  mov qword ptr [rbp-104], rax
  mov rax, 4294967295
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-136], rax
  mov rax, 3
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_bit_xor
.globl vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L1:
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-24], rax
  mov rax, 17
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-40], rax
  mov rdi, rbx
  mov rsi, 15
  call rt_bit_shl
  mov qword ptr [rbp-48], rax
  mov rax, 4294967295
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-80], rax
  mov rax, 19
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, 13
  call rt_bit_shl
  mov qword ptr [rbp-104], rax
  mov rax, 4294967295
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-136], rax
  mov rax, 10
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_bit_xor
.globl vuna_Vunac_x46_Base_x46_Hash_x46_expand16
vuna_Vunac_x46_Base_x46_Hash_x46_expand16:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3536
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L3
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L5
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L7
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L9
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L11
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L13
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L15
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L17
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L19
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L21
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L23
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L25
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 1
  jne .L27
  mov rdx, [rbp-408]
  mov r14, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L29
  mov rdx, [rbp-440]
  mov r13, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L31
  mov rdx, [rbp-472]
  mov r12, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L33
  mov rdx, [rbp-504]
  mov rbx, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, r12
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-136]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-704], rax
  mov r11, r14
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-168]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-760], rax
  mov r11, r13
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-200]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-816], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-232]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-872], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-264]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-296]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-984]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1040]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_add32
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-360]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma1Small
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1096]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1112], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-392]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sigma0Small
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1136]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1152], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1176], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1176]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1088]
  mov eax, eax
  mov qword ptr [rbp-1200], rax
  mov rax, 17
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1200]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1088]
  mov rsi, 15
  call rt_bit_shl
  mov qword ptr [rbp-1224], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1224]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1216]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1088]
  mov eax, eax
  mov qword ptr [rbp-1256], rax
  mov rax, 19
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1256]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1088]
  mov rsi, 13
  call rt_bit_shl
  mov qword ptr [rbp-1280], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1272]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1088]
  mov eax, eax
  mov qword ptr [rbp-1312], rax
  mov rax, 10
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1312]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1304]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1248]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1344]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1360], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1360]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1376], rax
  mov rax, r14
  mov eax, eax
  mov qword ptr [rbp-1384], rax
  mov rax, 7
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-1384]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1400], rax
  mov rdi, r14
  mov rsi, 25
  call rt_bit_shl
  mov qword ptr [rbp-1408], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1408]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1424], rax
  mov rdi, [rbp-1400]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1432], rax
  mov rax, r14
  mov eax, eax
  mov qword ptr [rbp-1440], rax
  mov rax, 18
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1456], rax
  mov rdi, r14
  mov rsi, 14
  call rt_bit_shl
  mov qword ptr [rbp-1464], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-1464]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1456]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1488], rax
  mov rax, r14
  mov eax, eax
  mov qword ptr [rbp-1496], rax
  mov rax, 3
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-1496]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1488]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1432]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1528]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1544], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1544]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1376]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1568], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1576], rax
  mov rdi, [rbp-1568]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1192]
  mov eax, eax
  mov qword ptr [rbp-1592], rax
  mov rax, 17
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1592]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1192]
  mov rsi, 15
  call rt_bit_shl
  mov qword ptr [rbp-1616], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1616]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1608]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-1192]
  mov eax, eax
  mov qword ptr [rbp-1648], rax
  mov rax, 19
  mov qword ptr [rbp-1656], rax
  mov rdi, [rbp-1648]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1664], rax
  mov rdi, [rbp-1192]
  mov rsi, 13
  call rt_bit_shl
  mov qword ptr [rbp-1672], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1672]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1688], rax
  mov rdi, [rbp-1664]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1192]
  mov eax, eax
  mov qword ptr [rbp-1704], rax
  mov rax, 10
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1704]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1720], rax
  mov rdi, [rbp-1696]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-1640]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1752], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1760], rax
  mov rdi, [rbp-1752]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1768], rax
  mov rax, r13
  mov eax, eax
  mov qword ptr [rbp-1776], rax
  mov rax, 7
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-1776]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1792], rax
  mov rdi, r13
  mov rsi, 25
  call rt_bit_shl
  mov qword ptr [rbp-1800], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1808], rax
  mov rdi, [rbp-1800]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1816], rax
  mov rdi, [rbp-1792]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1824], rax
  mov rax, r13
  mov eax, eax
  mov qword ptr [rbp-1832], rax
  mov rax, 18
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1832]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1848], rax
  mov rdi, r13
  mov rsi, 14
  call rt_bit_shl
  mov qword ptr [rbp-1856], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1864], rax
  mov rdi, [rbp-1856]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1872], rax
  mov rdi, [rbp-1848]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-1880], rax
  mov rax, r13
  mov eax, eax
  mov qword ptr [rbp-1888], rax
  mov rax, 3
  mov qword ptr [rbp-1896], rax
  mov rdi, [rbp-1888]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-1904], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1824]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-1920], rax
  mov r11, r14
  mov rdi, rax
  mov rsi, r11
  call rt_add
  mov qword ptr [rbp-1936], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1944], rax
  mov rdi, [rbp-1936]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1768]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1960], rax
  mov rax, 4294967295
  mov qword ptr [rbp-1968], rax
  mov rdi, [rbp-1960]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1584]
  mov eax, eax
  mov qword ptr [rbp-1984], rax
  mov rax, 17
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1984]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2000], rax
  mov rdi, [rbp-1584]
  mov rsi, 15
  call rt_bit_shl
  mov qword ptr [rbp-2008], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2016], rax
  mov rdi, [rbp-2008]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2024], rax
  mov rdi, [rbp-2000]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-1584]
  mov eax, eax
  mov qword ptr [rbp-2040], rax
  mov rax, 19
  mov qword ptr [rbp-2048], rax
  mov rdi, [rbp-2040]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2056], rax
  mov rdi, [rbp-1584]
  mov rsi, 13
  call rt_bit_shl
  mov qword ptr [rbp-2064], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2072], rax
  mov rdi, [rbp-2064]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2080], rax
  mov rdi, [rbp-2056]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-1584]
  mov eax, eax
  mov qword ptr [rbp-2096], rax
  mov rax, 10
  mov qword ptr [rbp-2104], rax
  mov rdi, [rbp-2096]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2112], rax
  mov rdi, [rbp-2088]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2120], rax
  mov rdi, [rbp-2032]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2144], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-2144]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2160], rax
  mov rax, r12
  mov eax, eax
  mov qword ptr [rbp-2168], rax
  mov rax, 7
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2168]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2184], rax
  mov rdi, r12
  mov rsi, 25
  call rt_bit_shl
  mov qword ptr [rbp-2192], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2200], rax
  mov rdi, [rbp-2192]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2208], rax
  mov rdi, [rbp-2184]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2216], rax
  mov rax, r12
  mov eax, eax
  mov qword ptr [rbp-2224], rax
  mov rax, 18
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2240], rax
  mov rdi, r12
  mov rsi, 14
  call rt_bit_shl
  mov qword ptr [rbp-2248], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2256], rax
  mov rdi, [rbp-2248]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2240]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2272], rax
  mov rax, r12
  mov eax, eax
  mov qword ptr [rbp-2280], rax
  mov rax, 3
  mov qword ptr [rbp-2288], rax
  mov rdi, [rbp-2280]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2296], rax
  mov rdi, [rbp-2272]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2304], rax
  mov rdi, [rbp-2216]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2312], rax
  mov r11, r13
  mov rdi, rax
  mov rsi, r11
  call rt_add
  mov qword ptr [rbp-2328], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2336], rax
  mov rdi, [rbp-2328]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2344], rax
  mov rdi, [rbp-2160]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2352], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2360], rax
  mov rdi, [rbp-2352]
  mov rsi, rax
  call rt_bit_and
  mov r15, rax
  mov rax, [rbp-1976]
  mov eax, eax
  mov qword ptr [rbp-2376], rax
  mov rax, 17
  mov qword ptr [rbp-2384], rax
  mov rdi, [rbp-2376]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2392], rax
  mov rdi, [rbp-1976]
  mov rsi, 15
  call rt_bit_shl
  mov qword ptr [rbp-2400], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2408], rax
  mov rdi, [rbp-2400]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2416], rax
  mov rdi, [rbp-2392]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-1976]
  mov eax, eax
  mov qword ptr [rbp-2432], rax
  mov rax, 19
  mov qword ptr [rbp-2440], rax
  mov rdi, [rbp-2432]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2448], rax
  mov rdi, [rbp-1976]
  mov rsi, 13
  call rt_bit_shl
  mov qword ptr [rbp-2456], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2464], rax
  mov rdi, [rbp-2456]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2472], rax
  mov rdi, [rbp-2448]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-1976]
  mov eax, eax
  mov qword ptr [rbp-2488], rax
  mov rax, 10
  mov qword ptr [rbp-2496], rax
  mov rdi, [rbp-2488]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-2480]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2512], rax
  mov rdi, [rbp-2424]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-2528], rax
  mov rdi, [rbp-2520]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2536], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2544], rax
  mov rdi, [rbp-2536]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2552], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-2560], rax
  mov rax, 7
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2560]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2576], rax
  mov rdi, rbx
  mov rsi, 25
  call rt_bit_shl
  mov qword ptr [rbp-2584], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2592], rax
  mov rdi, [rbp-2584]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2600], rax
  mov rdi, [rbp-2576]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2608], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-2616], rax
  mov rax, 18
  mov qword ptr [rbp-2624], rax
  mov rdi, [rbp-2616]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2632], rax
  mov rdi, rbx
  mov rsi, 14
  call rt_bit_shl
  mov qword ptr [rbp-2640], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2648], rax
  mov rdi, [rbp-2640]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2632]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2664], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-2672], rax
  mov rax, 3
  mov qword ptr [rbp-2680], rax
  mov rdi, [rbp-2672]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2688], rax
  mov rdi, [rbp-2664]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2696], rax
  mov rdi, [rbp-2608]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2704], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_add
  mov qword ptr [rbp-2720], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2728], rax
  mov rdi, [rbp-2720]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2736], rax
  mov rdi, [rbp-2552]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2744], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2752], rax
  mov rdi, [rbp-2744]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2760], rax
  mov rax, r15
  mov eax, eax
  mov qword ptr [rbp-2768], rax
  mov rax, 17
  mov qword ptr [rbp-2776], rax
  mov rdi, [rbp-2768]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2784], rax
  mov rdi, r15
  mov rsi, 15
  call rt_bit_shl
  mov qword ptr [rbp-2792], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2800], rax
  mov rdi, [rbp-2792]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2808], rax
  mov rdi, [rbp-2784]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2816], rax
  mov rax, r15
  mov eax, eax
  mov qword ptr [rbp-2824], rax
  mov rax, 19
  mov qword ptr [rbp-2832], rax
  mov rdi, [rbp-2824]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2840], rax
  mov rdi, r15
  mov rsi, 13
  call rt_bit_shl
  mov qword ptr [rbp-2848], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2856], rax
  mov rdi, [rbp-2848]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2864], rax
  mov rdi, [rbp-2840]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-2872], rax
  mov rax, r15
  mov eax, eax
  mov qword ptr [rbp-2880], rax
  mov rax, 10
  mov qword ptr [rbp-2888], rax
  mov rdi, [rbp-2880]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2896], rax
  mov rdi, [rbp-2872]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2904], rax
  mov rdi, [rbp-2816]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-2920], rax
  mov rdi, [rbp-2912]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2928], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2936], rax
  mov rdi, [rbp-2928]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-584]
  mov eax, eax
  mov qword ptr [rbp-2952], rax
  mov rax, 7
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2952]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-2968], rax
  mov rdi, [rbp-584]
  mov rsi, 25
  call rt_bit_shl
  mov qword ptr [rbp-2976], rax
  mov rax, 4294967295
  mov qword ptr [rbp-2984], rax
  mov rdi, [rbp-2976]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-2992], rax
  mov rdi, [rbp-2968]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-584]
  mov eax, eax
  mov qword ptr [rbp-3008], rax
  mov rax, 18
  mov qword ptr [rbp-3016], rax
  mov rdi, [rbp-3008]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-3024], rax
  mov rdi, [rbp-584]
  mov rsi, 14
  call rt_bit_shl
  mov qword ptr [rbp-3032], rax
  mov rax, 4294967295
  mov qword ptr [rbp-3040], rax
  mov rdi, [rbp-3032]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-3048], rax
  mov rdi, [rbp-3024]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-584]
  mov eax, eax
  mov qword ptr [rbp-3064], rax
  mov rax, 3
  mov qword ptr [rbp-3072], rax
  mov rdi, [rbp-3064]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-3080], rax
  mov rdi, [rbp-3056]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-3088], rax
  mov rdi, [rbp-3000]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-3096], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_add
  mov qword ptr [rbp-3112], rax
  mov rax, 4294967295
  mov qword ptr [rbp-3120], rax
  mov rdi, [rbp-3112]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-3128], rax
  mov rdi, [rbp-2944]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-3136], rax
  mov rax, 4294967295
  mov qword ptr [rbp-3144], rax
  mov rdi, [rbp-3136]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-3152], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-3160], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-3168], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-3176], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-3184], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-3200], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-3208], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-3216], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-3232], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-3240], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-3248], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-3256], rax
  mov qword ptr [rbp-3264], r15
  mov rax, [rbp-2760]
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3288], rax
  call rt_alloc32
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3304], rdx
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3320], rdx
  call rt_alloc32
  mov qword ptr [rbp-3328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r15
  mov rax, [rbp-3320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3336], rdx
  call rt_alloc32
  mov qword ptr [rbp-3344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3352], rdx
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3368], rdx
  call rt_alloc32
  mov qword ptr [rbp-3376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3368]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3384], rdx
  call rt_alloc32
  mov qword ptr [rbp-3392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3400], rdx
  call rt_alloc32
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3416], rdx
  call rt_alloc32
  mov qword ptr [rbp-3424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3432], rdx
  call rt_alloc32
  mov qword ptr [rbp-3440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3448], rdx
  call rt_alloc32
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3464], rdx
  call rt_alloc32
  mov qword ptr [rbp-3472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3480], rdx
  call rt_alloc32
  mov qword ptr [rbp-3488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3496], rdx
  call rt_alloc32
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3512], rdx
  call rt_alloc32
  mov qword ptr [rbp-3520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-3528], rdx
  call rt_alloc32
  mov qword ptr [rbp-3536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3528]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L34
  .L33:
  lea rax, [rip + rt_zero_ctor]
  .L34:
  jmp .L32
  .L31:
  lea rax, [rip + rt_zero_ctor]
  .L32:
  jmp .L30
  .L29:
  lea rax, [rip + rt_zero_ctor]
  .L30:
  jmp .L28
  .L27:
  lea rax, [rip + rt_zero_ctor]
  .L28:
  jmp .L26
  .L25:
  lea rax, [rip + rt_zero_ctor]
  .L26:
  jmp .L24
  .L23:
  lea rax, [rip + rt_zero_ctor]
  .L24:
  jmp .L22
  .L21:
  lea rax, [rip + rt_zero_ctor]
  .L22:
  jmp .L20
  .L19:
  lea rax, [rip + rt_zero_ctor]
  .L20:
  jmp .L18
  .L17:
  lea rax, [rip + rt_zero_ctor]
  .L18:
  jmp .L16
  .L15:
  lea rax, [rip + rt_zero_ctor]
  .L16:
  jmp .L14
  .L13:
  lea rax, [rip + rt_zero_ctor]
  .L14:
  jmp .L12
  .L11:
  lea rax, [rip + rt_zero_ctor]
  .L12:
  jmp .L10
  .L9:
  lea rax, [rip + rt_zero_ctor]
  .L10:
  jmp .L8
  .L7:
  lea rax, [rip + rt_zero_ctor]
  .L8:
  jmp .L6
  .L5:
  lea rax, [rip + rt_zero_ctor]
  .L6:
  jmp .L4
  .L3:
  lea rax, [rip + rt_zero_ctor]
  .L4:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_rounds16
vuna_Vunac_x46_Base_x46_Hash_x46_rounds16:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov r14, rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov r15, [rbp+64]
  mov rax, [rbp+72]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+80]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+88]
  mov qword ptr [rbp-88], rax
  .L35:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L36
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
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
  jne .L38
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-168], rax
  mov rax, 6
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-184], rax
  mov rdi, rbx
  mov rsi, 26
  call rt_bit_shl
  mov qword ptr [rbp-192], rax
  mov rax, 4294967295
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-224], rax
  mov rax, 11
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-240], rax
  mov rdi, rbx
  mov rsi, 21
  call rt_bit_shl
  mov qword ptr [rbp-248], rax
  mov rax, 4294967295
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  mov eax, eax
  mov qword ptr [rbp-280], rax
  mov rax, 25
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-296], rax
  mov rdi, rbx
  mov rsi, 7
  call rt_bit_shl
  mov qword ptr [rbp-304], rax
  mov rax, 4294967295
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-352], rax
  mov rax, 4294967295
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  mov r11, [rbp-56]
  and rax, r11
  mov r11, rbx
  xor r11, -1
  and r11, r15
  xor rax, r11
  mov r11, [rbp-144]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-384], rax
  mov rax, 4294967295
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-416], rax
  mov rax, 4294967295
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-432], rax
  mov rax, r12
  mov eax, eax
  mov qword ptr [rbp-440], rax
  mov rax, 2
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-456], rax
  mov rdi, r12
  mov rsi, 30
  call rt_bit_shl
  mov qword ptr [rbp-464], rax
  mov rax, 4294967295
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-488], rax
  mov rax, r12
  mov eax, eax
  mov qword ptr [rbp-496], rax
  mov rax, 13
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-512], rax
  mov rdi, r12
  mov rsi, 19
  call rt_bit_shl
  mov qword ptr [rbp-520], rax
  mov rax, 4294967295
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-544], rax
  mov rax, r12
  mov eax, eax
  mov qword ptr [rbp-552], rax
  mov rax, 22
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-568], rax
  mov rdi, r12
  mov rsi, 10
  call rt_bit_shl
  mov qword ptr [rbp-576], rax
  mov rax, 4294967295
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call rt_bit_xor
  mov qword ptr [rbp-616], rax
  mov rax, r12
  and rax, r14
  mov r11, r12
  and r11, r13
  mov r10, r14
  mov r8, r13
  and r10, r8
  xor r11, r10
  xor rax, r11
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-632], rax
  mov rax, 4294967295
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-432]
  mov r11, [rbp-648]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-656], rax
  mov r10, r12
  mov qword ptr [rbp-672], r14
  mov qword ptr [rbp-680], r13
  mov rax, [rbp-40]
  mov r11, [rbp-432]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-688], rax
  mov r11, rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-704], rax
  mov qword ptr [rbp-72], r15
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-88], rax
  mov r12, [rbp-656]
  mov r14, r10
  mov r13, [rbp-672]
  mov rax, [rbp-680]
  mov qword ptr [rbp-40], rax
  mov rbx, [rbp-688]
  mov qword ptr [rbp-56], r11
  mov rax, [rbp-704]
  mov r15, rax
  jmp .L35
  .L38:
  cmp qword ptr [rbp-136], 0
  jne .L40
  .L38x:
  mov qword ptr [rbp-712], r12
  mov qword ptr [rbp-720], r14
  mov qword ptr [rbp-728], r13
  mov rax, [rbp-40]
  mov qword ptr [rbp-736], rax
  mov qword ptr [rbp-744], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-752], rax
  mov qword ptr [rbp-760], r15
  mov rax, [rbp-72]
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
  mov qword ptr [rbp-776], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r15
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r13
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r14
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r12
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L41
  .L40:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-136]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call rt_trap_case
  .L41:
  .L39:
  jmp .L37
  .L36:
  cmp qword ptr [rbp-104], 0
  jne .L42
  .L36x:
  mov qword ptr [rbp-904], r12
  mov qword ptr [rbp-912], r14
  mov qword ptr [rbp-920], r13
  mov rax, [rbp-40]
  mov qword ptr [rbp-928], rax
  mov qword ptr [rbp-936], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-952], r15
  mov rax, [rbp-72]
  mov qword ptr [rbp-960], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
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
  mov qword ptr [rdx+8], r15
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
  mov rax, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r13
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r14
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], r12
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  jmp .L43
  .L42:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L43:
  .L37:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_rounds16Next
vuna_Vunac_x46_Base_x46_Hash_x46_rounds16Next:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L44:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L45
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L47
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L49
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L51
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L53
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L55
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L57
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L59
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_rounds16
  add rsp, 32
  jmp .L60
  .L59:
  mov rax, [rbp-16]
  .L60:
  jmp .L58
  .L57:
  mov rax, [rbp-16]
  .L58:
  jmp .L56
  .L55:
  mov rax, [rbp-16]
  .L56:
  jmp .L54
  .L53:
  mov rax, [rbp-16]
  .L54:
  jmp .L52
  .L51:
  mov rax, [rbp-16]
  .L52:
  jmp .L50
  .L49:
  mov rax, [rbp-16]
  .L50:
  jmp .L48
  .L47:
  mov rax, [rbp-16]
  .L48:
  jmp .L46
  .L45:
  mov rax, [rbp-16]
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_compress
vuna_Vunac_x46_Base_x46_Hash_x46_compress:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L62
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L64
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L66
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L68
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L70
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L72
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L74
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L76
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Hash_x46_expand16
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_expand16
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_expand16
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
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK0]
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
  call vuna_Vunac_x46_Base_x46_Hash_x46_rounds16
  add rsp, 32
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  mov rsi, [rbp-288]
  mov rdx, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK1]
  call vuna_Vunac_x46_Base_x46_Hash_x46_rounds16Next
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov rsi, [rbp-296]
  mov rdx, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK2]
  call vuna_Vunac_x46_Base_x46_Hash_x46_rounds16Next
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov rsi, [rbp-304]
  mov rdx, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaK3]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Hash_x46_rounds16Next
  .L76:
  mov rax, [rbp-16]
  .L77:
  jmp .L75
  .L74:
  mov rax, [rbp-16]
  .L75:
  jmp .L73
  .L72:
  mov rax, [rbp-16]
  .L73:
  jmp .L71
  .L70:
  mov rax, [rbp-16]
  .L71:
  jmp .L69
  .L68:
  mov rax, [rbp-16]
  .L69:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_zipAdd
vuna_Vunac_x46_Base_x46_Hash_x46_zipAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L79
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L81
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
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
  mov qword ptr [rbp-144], rax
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L89
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L91
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L93
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L95
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L97
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L99
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L101
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 1
  jne .L103
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 1
  jne .L105
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L107
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 1
  jne .L109
  mov rdx, [rbp-512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov r11, [rbp-304]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-80]
  mov r11, [rbp-336]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-112]
  mov r11, [rbp-368]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-144]
  mov r11, [rbp-400]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-176]
  mov r11, [rbp-432]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-208]
  mov r11, [rbp-464]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-240]
  mov r11, [rbp-496]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-272]
  mov r11, [rbp-528]
  add rax, r11
  mov eax, eax
  mov qword ptr [rbp-600], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L110
  .L109:
  mov rax, [rbp-16]
  .L110:
  jmp .L108
  .L107:
  mov rax, [rbp-16]
  .L108:
  jmp .L106
  .L105:
  mov rax, [rbp-16]
  .L106:
  jmp .L104
  .L103:
  mov rax, [rbp-16]
  .L104:
  jmp .L102
  .L101:
  mov rax, [rbp-16]
  .L102:
  jmp .L100
  .L99:
  mov rax, [rbp-16]
  .L100:
  jmp .L98
  .L97:
  mov rax, [rbp-16]
  .L98:
  jmp .L96
  .L95:
  mov rax, [rbp-16]
  .L96:
  jmp .L94
  .L93:
  mov rax, [rbp-16]
  .L94:
  jmp .L92
  .L91:
  mov rax, [rbp-16]
  .L92:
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
  jmp .L80
  .L79:
  mov rax, [rbp-16]
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_paddedLen
vuna_Vunac_x46_Base_x46_Hash_x46_paddedLen:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .L111:
  mov rax, rdi
  add rax, 1
  mov r11, rdi
  add r11, 1
  test r11, r11
  lea r10, [r11+63]
  cmovns r10, r11
  sar r10, 6
  imul r10, 64
  sub rax, r10
  mov qword ptr [rbp-24], rax
  cmp rax, 56
  jg .L112
  mov rax, rdi
  add rax, 1
  mov r11, 56
  mov r10, [rbp-24]
  sub r11, r10
  add rax, r11
  add rax, 8
  jmp .L113
  .L112:
  mov rax, rdi
  add rax, 1
  mov r11, 120
  mov r10, [rbp-24]
  sub r11, r10
  add rax, r11
  add rax, 8
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_paddedByte
vuna_Vunac_x46_Base_x46_Hash_x46_paddedByte:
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
  .L114:
  cmp rbx, r12
  jge .L115
  .L114x:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L117
  cmp r11, r10
  jge .L117
  movzx rax, byte ptr [rax+r11+8]
  jmp .L118
  .L117:
  mov rax, -1
  .L118:
  jmp .L116
  .L115:
  cmp rbx, r12
  jne .L119
  .L115x:
  mov rax, 128
  jmp .L120
  .L119:
  mov r11, rbx
  mov r10, [rbp-32]
  mov r8, 8
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  setl al
  test rax, rax
  je .L121
  mov rax, 0
  jmp .L122
  .L121:
  mov rax, r12
  imul rax, 8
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
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_bit_shr
  mov qword ptr [rbp-64], rax
  mov rax, 255
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_bit_and
  .L122:
  .L120:
  .L116:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r14, rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L123:
  mov rax, [rbp-40]
  imul rax, 64
  mov r11, [rbp-48]
  imul r11, 4
  add rax, r11
  mov rbx, rax
  mov rdi, [rbp-16]
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  call vuna_Vunac_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov r11, r14
  mov r10, r13
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov r11, r14
  mov r10, r13
  mov rax, rbx
  add rax, 2
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  mov rsi, 24
  call rt_bit_shl
  mov qword ptr [rbp-152], rax
  mov rax, 4294967295
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, 16
  call rt_bit_shl
  mov qword ptr [rbp-176], rax
  mov rax, 4294967295
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-144]
  mov rsi, 8
  call rt_bit_shl
  mov qword ptr [rbp-208], rax
  mov rax, 4294967295
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov r11, r14
  mov r10, r13
  mov rax, rbx
  add rax, 3
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_paddedByte
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_bit_or
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_bit_or
.globl vuna_Vunac_x46_Base_x46_Hash_x46_chunkWordsString
vuna_Vunac_x46_Base_x46_Hash_x46_chunkWordsString:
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
  .L124:
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 0
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 1
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 2
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 3
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 4
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 5
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 6
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 7
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 8
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 9
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 10
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 11
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 12
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 13
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 14
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, r13
  mov rdx, r12
  mov rcx, rbx
  mov r8, 15
  call vuna_Vunac_x46_Base_x46_Hash_x46_wordAtString
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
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
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_blocksGo
vuna_Vunac_x46_Base_x46_Hash_x46_blocksGo:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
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
  .L125:
  jmp .L127
  .L126:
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
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  call vuna_Vunac_x46_Base_x46_Hash_x46_chunkWordsString
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_compress
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_zipAdd
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov rbx, rax
  .L127:
  test r12, r12
  jg .L126
  .L127x:
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString
vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L128:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_paddedLen
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  test rax, rax
  lea r11, [rax+63]
  cmovns r11, rax
  sar r11, 6
  mov qword ptr [rbp-64], r11
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_shaInit]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, r11
  mov r8, [rbp-72]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Hash_x46_blocksGo
.globl vuna_Vunac_x46_Base_x46_Hash_x46_digestOfString
vuna_Vunac_x46_Base_x46_Hash_x46_digestOfString:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L129:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString
.globl vuna_Vunac_x46_Base_x46_Hash_x46_digestIntOf
vuna_Vunac_x46_Base_x46_Hash_x46_digestIntOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L130:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9472
  mov qword ptr [rbp-40], rax
  mov rax, 4611686018427387903
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.globl vuna_Vunac_x46_Base_x46_Hash_x46_laneMask
vuna_Vunac_x46_Base_x46_Hash_x46_laneMask:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_prehashGo
vuna_Vunac_x46_Base_x46_Hash_x46_prehashGo:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  .L131:
  mov rax, [rbp-16]
  test rax, rax
  jg .L132
  mov rdi, r14
  call rt_str_from_int
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, r13
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, r12
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  jmp .L133
  .L132:
  mov rax, [rbp-64]
  mov r11, r15
  mov r10, [rax]
  test r11, r11
  jl .L134
  cmp r11, r10
  jge .L134
  movzx rax, byte ptr [rax+r11+8]
  jmp .L135
  .L134:
  mov rax, -1
  .L135:
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-16], rax
  add r15, 1
  imul r14, 131
  mov r11, [rbp-96]
  add r14, r11
  mov r11, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_laneMask]
  and r14, r11
  imul r13, 137
  mov r11, [rbp-96]
  add r13, r11
  mov r11, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_laneMask]
  and r13, r11
  imul r12, 139
  mov r11, [rbp-96]
  add r12, r11
  mov r11, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_laneMask]
  and r12, r11
  imul rbx, 149
  mov r11, [rbp-96]
  add rbx, r11
  mov r11, [rip + rt_caf_Vunac_x46_Base_x46_Hash_x46_laneMask]
  and rbx, r11
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  jmp .L131
  .L133:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Hash_x46_contentKey
vuna_Vunac_x46_Base_x46_Hash_x46_contentKey:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L136:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 2
  mov qword ptr [rbp-56], rax
  mov rax, 3
  mov qword ptr [rbp-64], rax
  mov rax, 4
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov r9, [rbp-72]
  call vuna_Vunac_x46_Base_x46_Hash_x46_prehashGo
  add rsp, 16
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9472
  mov qword ptr [rbp-104], rax
  mov rax, 4611686018427387903
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_bit_and
.globl vuna_Vunac_x46_Base_x46_Hash_x46_hex8
vuna_Vunac_x46_Base_x46_Hash_x46_hex8:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L137:
  mov rax, rbx
  test rax, rax
  lea r11, [rax+268435455]
  cmovns r11, rax
  sar r11, 28
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-24], rax
  cmp rax, 10
  jge .L138
  mov rdi, rax
  call rt_str_from_int
  jmp .L139
  .L138:
  mov rax, 87
  mov r11, [rbp-24]
  add rax, r11
  mov qword ptr [rbp-32], rax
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
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_strPack
  .L139:
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  test rax, rax
  lea r11, [rax+16777215]
  cmovns r11, rax
  sar r11, 24
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-72], rax
  cmp rax, 10
  jge .L140
  mov rdi, rax
  call rt_str_from_int
  jmp .L141
  .L140:
  mov rax, 87
  mov r11, [rbp-72]
  add rax, r11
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
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call rt_strPack
  .L141:
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  test rax, rax
  lea r11, [rax+1048575]
  cmovns r11, rax
  sar r11, 20
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-120], rax
  cmp rax, 10
  jge .L142
  mov rdi, rax
  call rt_str_from_int
  jmp .L143
  .L142:
  mov rax, 87
  mov r11, [rbp-120]
  add rax, r11
  mov qword ptr [rbp-128], rax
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
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call rt_strPack
  .L143:
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  test rax, rax
  lea r11, [rax+65535]
  cmovns r11, rax
  sar r11, 16
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-168], rax
  cmp rax, 10
  jge .L144
  mov rdi, rax
  call rt_str_from_int
  jmp .L145
  .L144:
  mov rax, 87
  mov r11, [rbp-168]
  add rax, r11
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
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call rt_strPack
  .L145:
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  test rax, rax
  lea r11, [rax+4095]
  cmovns r11, rax
  sar r11, 12
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-216], rax
  cmp rax, 10
  jge .L146
  mov rdi, rax
  call rt_str_from_int
  jmp .L147
  .L146:
  mov rax, 87
  mov r11, [rbp-216]
  add rax, r11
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
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_strPack
  .L147:
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  test rax, rax
  lea r11, [rax+255]
  cmovns r11, rax
  sar r11, 8
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-264], rax
  cmp rax, 10
  jge .L148
  mov rdi, rax
  call rt_str_from_int
  jmp .L149
  .L148:
  mov rax, 87
  mov r11, [rbp-264]
  add rax, r11
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call rt_strPack
  .L149:
  mov qword ptr [rbp-304], rax
  mov rax, rbx
  test rax, rax
  lea r11, [rax+15]
  cmovns r11, rax
  sar r11, 4
  mov rax, 15
  and r11, rax
  mov rax, r11
  mov qword ptr [rbp-312], rax
  cmp rax, 10
  jge .L150
  mov rdi, rax
  call rt_str_from_int
  jmp .L151
  .L150:
  mov rax, 87
  mov r11, [rbp-312]
  add rax, r11
  mov qword ptr [rbp-320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  call rt_strPack
  .L151:
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  and rax, 15
  mov qword ptr [rbp-360], rax
  cmp rax, 10
  jge .L152
  mov rdi, rax
  call rt_str_from_int
  jmp .L153
  .L152:
  mov rax, 87
  mov r11, [rbp-360]
  add rax, r11
  mov qword ptr [rbp-368], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rdi, rax
  call rt_strPack
  .L153:
  mov qword ptr [rbp-400], rax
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
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-520], rdx
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Base_x46_Hash_x46_digestHex
vuna_Vunac_x46_Base_x46_Hash_x46_digestHex:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L154:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9473
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Base_x46_Hash_x46_contentAddress
vuna_Vunac_x46_Base_x46_Hash_x46_contentAddress:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L155:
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
  push rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  call vuna_Vunac_x46_Base_x46_Hash_x46_prehashGo
  add rsp, 16
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9473
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Base_x46_Hash_x46_contentKeyAndAddress
vuna_Vunac_x46_Base_x46_Hash_x46_contentKeyAndAddress:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L156:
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
  push rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  call vuna_Vunac_x46_Base_x46_Hash_x46_prehashGo
  add rsp, 16
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Hash_x46_sha256OfString
  mov qword ptr [rbp-88], rax
  mov rdi, 0
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s9472
  mov qword ptr [rbp-96], rax
  mov rax, 4611686018427387903
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_bit_and
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9473
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_strConcatMany
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
