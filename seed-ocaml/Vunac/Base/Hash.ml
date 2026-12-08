open Vuna_runtime
type t_Digest = int Core.t_List

# 26 "Vunac/Base/Hash.vuna"
let v_digestLanes = (fun (mc0 : t_Digest) -> (let dtb__0 = mc0 in dtb__0))

# 50 "Vunac/Base/Hash.vuna"
let v_digestInt = (fun (mc0 : t_Digest) -> (let dtb__1 = mc0 in ((B_dData_dBits.v_band (((B_dData_dList.v_foldl (fun (h : int) (lane : int) -> ((h * 1000003) + lane))) 0) dtb__1)) 4611686018427387903)))

# 86 "Vunac/Base/Hash.vuna"
let v_shaInit = (Core.C_List__x58__x58_ (1779033703, (Core.C_List__x58__x58_ (3144134277, (Core.C_List__x58__x58_ (1013904242, (Core.C_List__x58__x58_ (2773480762, (Core.C_List__x58__x58_ (1359893119, (Core.C_List__x58__x58_ (2600822924, (Core.C_List__x58__x58_ (528734635, (Core.C_List__x58__x58_ (1541459225, Core.C_List_Nil))))))))))))))))

# 91 "Vunac/Base/Hash.vuna"
let v_shaK = (Core.C_List__x58__x58_ (1116352408, (Core.C_List__x58__x58_ (1899447441, (Core.C_List__x58__x58_ (3049323471, (Core.C_List__x58__x58_ (3921009573, (Core.C_List__x58__x58_ (961987163, (Core.C_List__x58__x58_ (1508970993, (Core.C_List__x58__x58_ (2453635748, (Core.C_List__x58__x58_ (2870763221, (Core.C_List__x58__x58_ (3624381080, (Core.C_List__x58__x58_ (310598401, (Core.C_List__x58__x58_ (607225278, (Core.C_List__x58__x58_ (1426881987, (Core.C_List__x58__x58_ (1925078388, (Core.C_List__x58__x58_ (2162078206, (Core.C_List__x58__x58_ (2614888103, (Core.C_List__x58__x58_ (3248222580, (Core.C_List__x58__x58_ (3835390401, (Core.C_List__x58__x58_ (4022224774, (Core.C_List__x58__x58_ (264347078, (Core.C_List__x58__x58_ (604807628, (Core.C_List__x58__x58_ (770255983, (Core.C_List__x58__x58_ (1249150122, (Core.C_List__x58__x58_ (1555081692, (Core.C_List__x58__x58_ (1996064986, (Core.C_List__x58__x58_ (2554220882, (Core.C_List__x58__x58_ (2821834349, (Core.C_List__x58__x58_ (2952996808, (Core.C_List__x58__x58_ (3210313671, (Core.C_List__x58__x58_ (3336571891, (Core.C_List__x58__x58_ (3584528711, (Core.C_List__x58__x58_ (113926993, (Core.C_List__x58__x58_ (338241895, (Core.C_List__x58__x58_ (666307205, (Core.C_List__x58__x58_ (773529912, (Core.C_List__x58__x58_ (1294757372, (Core.C_List__x58__x58_ (1396182291, (Core.C_List__x58__x58_ (1695183700, (Core.C_List__x58__x58_ (1986661051, (Core.C_List__x58__x58_ (2177026350, (Core.C_List__x58__x58_ (2456956037, (Core.C_List__x58__x58_ (2730485921, (Core.C_List__x58__x58_ (2820302411, (Core.C_List__x58__x58_ (3259730800, (Core.C_List__x58__x58_ (3345764771, (Core.C_List__x58__x58_ (3516065817, (Core.C_List__x58__x58_ (3600352804, (Core.C_List__x58__x58_ (4094571909, (Core.C_List__x58__x58_ (275423344, (Core.C_List__x58__x58_ (430227734, (Core.C_List__x58__x58_ (506948616, (Core.C_List__x58__x58_ (659060556, (Core.C_List__x58__x58_ (883997877, (Core.C_List__x58__x58_ (958139571, (Core.C_List__x58__x58_ (1322822218, (Core.C_List__x58__x58_ (1537002063, (Core.C_List__x58__x58_ (1747873779, (Core.C_List__x58__x58_ (1955562222, (Core.C_List__x58__x58_ (2024104815, (Core.C_List__x58__x58_ (2227730452, (Core.C_List__x58__x58_ (2361852424, (Core.C_List__x58__x58_ (2428436474, (Core.C_List__x58__x58_ (2756734187, (Core.C_List__x58__x58_ (3204031479, (Core.C_List__x58__x58_ (3329325298, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 161 "Vunac/Base/Hash.vuna"
let v_shaK0 = ((B_dData_dList.v_take 16) v_shaK)

# 165 "Vunac/Base/Hash.vuna"
let v_shaK1 = ((B_dData_dList.v_take 16) ((B_dData_dList.v_drop 16) v_shaK))

# 169 "Vunac/Base/Hash.vuna"
let v_shaK2 = ((B_dData_dList.v_take 16) ((B_dData_dList.v_drop 32) v_shaK))

# 173 "Vunac/Base/Hash.vuna"
let v_shaK3 = ((B_dData_dList.v_take 16) ((B_dData_dList.v_drop 48) v_shaK))

# 177 "Vunac/Base/Hash.vuna"
let rec v_lenInt = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (1 + (v_lenInt dtb__3))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vunac/Base/Hash.vuna"
let v_zeros = (fun (n : int) -> ((B_dData_dList.v_map (fun (_u : int) -> 0)) ((B_dData_dList.v_range 0) n)))

# 186 "Vunac/Base/Hash.vuna"
let v_lenBytes = (fun (n : int) -> (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 56)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 48)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 40)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 32)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 24)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 16)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band ((B_dData_dBits.v_shr n) 8)) 255), (Core.C_List__x58__x58_ (((B_dData_dBits.v_band n) 255), Core.C_List_Nil)))))))))))))))))

# 200 "Vunac/Base/Hash.vuna"
let v_padMessage = (fun (bytes : int Core.t_List) -> (let n = (v_lenInt bytes) in (let r = ((n + 1) - ((if 64 = 0 then failwith "division by zero" else (n + 1) / 64) * 64)) in (let zerosNeeded = (if (r <= 56) then (56 - r) else (120 - r)) in ((B_dData_dList.v_append ((B_dData_dList.v_append ((B_dData_dList.v_append bytes) (Core.C_List__x58__x58_ (128, Core.C_List_Nil)))) (v_zeros zerosNeeded))) (v_lenBytes (n * 8)))))))

# 213 "Vunac/Base/Hash.vuna"
let[@tail_mod_cons] rec v_chunks = (fun (k : int) (bytes : int Core.t_List) -> (if (k <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (((B_dData_dList.v_take 64) bytes), ((v_chunks (k - 1)) ((B_dData_dList.v_drop 64) bytes))))))

# 209 "Vunac/Base/Hash.vuna"
let v_chunk64 = (fun (bytes : int Core.t_List) -> ((v_chunks (if 64 = 0 then failwith "division by zero" else ((v_lenInt bytes) + 63) / 64)) bytes))

# 217 "Vunac/Base/Hash.vuna"
let[@tail_mod_cons] rec v_chunkWords = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__5 with
  | Core.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__7 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (match dtb__9 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (Core.C_List__x58__x58_ (((B_dData_dBits.v_bor ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl32 dtb__4) 24)) ((B_dData_dBits.v_shl32 dtb__6) 16))) ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl32 dtb__8) 8)) dtb__10)), (v_chunkWords dtb__11)))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 224 "Vunac/Base/Hash.vuna"
let v_rotrC = (fun (x : int) (n : int) (m : int) -> ((B_dData_dBits.v_bor ((B_dData_dBits.v_shr32 x) n)) ((B_dData_dBits.v_shl32 x) m)))

# 228 "Vunac/Base/Hash.vuna"
let v_sigma0Small = (fun (x : int) -> ((B_dData_dBits.v_bxor (((v_rotrC x) 7) 25)) ((B_dData_dBits.v_bxor (((v_rotrC x) 18) 14)) ((B_dData_dBits.v_shr32 x) 3))))

# 232 "Vunac/Base/Hash.vuna"
let v_sigma1Small = (fun (x : int) -> ((B_dData_dBits.v_bxor (((v_rotrC x) 17) 15)) ((B_dData_dBits.v_bxor (((v_rotrC x) 19) 13)) ((B_dData_dBits.v_shr32 x) 10))))

# 236 "Vunac/Base/Hash.vuna"
let v_bigSigma0 = (fun (x : int) -> ((B_dData_dBits.v_bxor (((v_rotrC x) 2) 30)) ((B_dData_dBits.v_bxor (((v_rotrC x) 13) 19)) (((v_rotrC x) 22) 10))))

# 240 "Vunac/Base/Hash.vuna"
let v_bigSigma1 = (fun (x : int) -> ((B_dData_dBits.v_bxor (((v_rotrC x) 6) 26)) ((B_dData_dBits.v_bxor (((v_rotrC x) 11) 21)) (((v_rotrC x) 25) 7))))

# 246 "Vunac/Base/Hash.vuna"
let v_expand16 = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (match dtb__13 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__15 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (match dtb__17 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__19 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__21 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__23 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (match dtb__25 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__27 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__29 with
  | Core.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__31 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__33 with
  | Core.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__35 with
  | Core.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__37 with
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__39 with
  | Core.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__41 with
  | Core.C_List__x58__x58_ (dtb__42, dtb__43) -> (let n0 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small dtb__40)) dtb__30)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__14)) dtb__12)) in (let n1 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small dtb__42)) dtb__32)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__16)) dtb__14)) in (let n2 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n0)) dtb__34)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__18)) dtb__16)) in (let n3 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n1)) dtb__36)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__20)) dtb__18)) in (let n4 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n2)) dtb__38)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__22)) dtb__20)) in (let n5 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n3)) dtb__40)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__24)) dtb__22)) in (let n6 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n4)) dtb__42)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__26)) dtb__24)) in (let n7 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n5)) n0)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__28)) dtb__26)) in (let n8 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n6)) n1)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__30)) dtb__28)) in (let n9 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n7)) n2)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__32)) dtb__30)) in (let n10 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n8)) n3)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__34)) dtb__32)) in (let n11 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n9)) n4)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__36)) dtb__34)) in (let n12 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n10)) n5)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__38)) dtb__36)) in (let n13 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n11)) n6)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__40)) dtb__38)) in (let n14 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n12)) n7)) ((B_dData_dBits.v_add32 (v_sigma0Small dtb__42)) dtb__40)) in (let n15 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 (v_sigma1Small n13)) n8)) ((B_dData_dBits.v_add32 (v_sigma0Small n0)) dtb__42)) in (Core.C_List__x58__x58_ (n0, (Core.C_List__x58__x58_ (n1, (Core.C_List__x58__x58_ (n2, (Core.C_List__x58__x58_ (n3, (Core.C_List__x58__x58_ (n4, (Core.C_List__x58__x58_ (n5, (Core.C_List__x58__x58_ (n6, (Core.C_List__x58__x58_ (n7, (Core.C_List__x58__x58_ (n8, (Core.C_List__x58__x58_ (n9, (Core.C_List__x58__x58_ (n10, (Core.C_List__x58__x58_ (n11, (Core.C_List__x58__x58_ (n12, (Core.C_List__x58__x58_ (n13, (Core.C_List__x58__x58_ (n14, (Core.C_List__x58__x58_ (n15, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 269 "Vunac/Base/Hash.vuna"
let v_ch32 = (fun (e : int) (f : int) (g : int) -> ((B_dData_dBits.v_bxor ((B_dData_dBits.v_band e) f)) ((B_dData_dBits.v_band (B_dData_dBits.v_bnot e)) g)))

# 273 "Vunac/Base/Hash.vuna"
let v_maj32 = (fun (a : int) (b : int) (c : int) -> ((B_dData_dBits.v_bxor ((B_dData_dBits.v_band a) b)) ((B_dData_dBits.v_bxor ((B_dData_dBits.v_band a) c)) ((B_dData_dBits.v_band b) c))))

# 277 "Vunac/Base/Hash.vuna"
let rec v_rounds16 = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) (mc6 : int) (mc7 : int) (mc8 : int Core.t_List) (mc9 : int Core.t_List) -> (match mc8 with
  | Core.C_List__x58__x58_ (dtb__44, dtb__45) -> (match mc9 with
  | Core.C_List__x58__x58_ (dtb__46, dtb__47) -> (let t1 = ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 ((B_dData_dBits.v_add32 mc7) (v_bigSigma1 mc4))) ((B_dData_dBits.v_add32 (((v_ch32 mc4) mc5) mc6)) dtb__46))) dtb__44) in (let t2 = ((B_dData_dBits.v_add32 (v_bigSigma0 mc0)) (((v_maj32 mc0) mc1) mc2)) in ((((((((((v_rounds16 ((B_dData_dBits.v_add32 t1) t2)) mc0) mc1) mc2) ((B_dData_dBits.v_add32 mc3) t1)) mc4) mc5) mc6) dtb__45) dtb__47)))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, (Core.C_List__x58__x58_ (mc2, (Core.C_List__x58__x58_ (mc3, (Core.C_List__x58__x58_ (mc4, (Core.C_List__x58__x58_ (mc5, (Core.C_List__x58__x58_ (mc6, (Core.C_List__x58__x58_ (mc7, Core.C_List_Nil))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, (Core.C_List__x58__x58_ (mc2, (Core.C_List__x58__x58_ (mc3, (Core.C_List__x58__x58_ (mc4, (Core.C_List__x58__x58_ (mc5, (Core.C_List__x58__x58_ (mc6, (Core.C_List__x58__x58_ (mc7, Core.C_List_Nil))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vunac/Base/Hash.vuna"
let v_rounds16Next = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__49 with
  | Core.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__51 with
  | Core.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__53 with
  | Core.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__55 with
  | Core.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__57 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__59 with
  | Core.C_List__x58__x58_ (dtb__60, dtb__61) -> (match dtb__61 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> ((((((((((v_rounds16 dtb__48) dtb__50) dtb__52) dtb__54) dtb__56) dtb__58) dtb__60) dtb__62) mc1) mc2)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
))

# 295 "Vunac/Base/Hash.vuna"
let v_compress = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | Core.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (match dtb__69 with
  | Core.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__71 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (let g1 = (v_expand16 mc1) in (let g2 = (v_expand16 g1) in (let g3 = (v_expand16 g2) in (let s1 = ((((((((((v_rounds16 dtb__64) dtb__66) dtb__68) dtb__70) dtb__72) dtb__74) dtb__76) dtb__78) mc1) v_shaK0) in (let s2 = (((v_rounds16Next s1) g1) v_shaK1) in (let s3 = (((v_rounds16Next s2) g2) v_shaK2) in (((v_rounds16Next s3) g3) v_shaK3)))))))
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
))

# 308 "Vunac/Base/Hash.vuna"
let v_zipAdd = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (match dtb__81 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (match dtb__83 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__85 with
  | Core.C_List__x58__x58_ (dtb__86, dtb__87) -> (match dtb__87 with
  | Core.C_List__x58__x58_ (dtb__88, dtb__89) -> (match dtb__89 with
  | Core.C_List__x58__x58_ (dtb__90, dtb__91) -> (match dtb__91 with
  | Core.C_List__x58__x58_ (dtb__92, dtb__93) -> (match dtb__93 with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__96, dtb__97) -> (match dtb__97 with
  | Core.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__99 with
  | Core.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__101 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__103 with
  | Core.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__105 with
  | Core.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__107 with
  | Core.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__80) dtb__96), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__82) dtb__98), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__84) dtb__100), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__86) dtb__102), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__88) dtb__104), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__90) dtb__106), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__92) dtb__108), (Core.C_List__x58__x58_ (((B_dData_dBits.v_add32 dtb__94) dtb__110), Core.C_List_Nil))))))))))))))))
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
))

# 323 "Vunac/Base/Hash.vuna"
let v_compressBlock = (fun (st : int Core.t_List) (block : int Core.t_List) -> ((v_zipAdd st) ((v_compress st) (v_chunkWords block))))

# 327 "Vunac/Base/Hash.vuna"
let v_sha256Bytes = (fun (bytes : int Core.t_List) -> (((B_dData_dList.v_foldl v_compressBlock) v_shaInit) (v_chunk64 (v_padMessage bytes))))

# 30 "Vunac/Base/Hash.vuna"
let v_digestOfBytes = (fun (bytes : int Core.t_List) -> (v_sha256Bytes bytes))

# 334 "Vunac/Base/Hash.vuna"
let v_paddedLen = (fun (n : int) -> (let r = ((n + 1) - ((if 64 = 0 then failwith "division by zero" else (n + 1) / 64) * 64)) in (let z = (if (r <= 56) then (56 - r) else (120 - r)) in (((n + 1) + z) + 8))))

# 342 "Vunac/Base/Hash.vuna"
let v_paddedByte = (fun (s : string) (n : int) (total : int) (i : int) -> (if (i < n) then (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) else (if (i = n) then 128 else (if (i < (total - 8)) then 0 else ((B_dData_dBits.v_band ((B_dData_dBits.v_shr (n * 8)) (8 * (7 - (i - (total - 8)))))) 255)))))

# 351 "Vunac/Base/Hash.vuna"
let v_wordAtString = (fun (s : string) (n : int) (total : int) (b : int) (j : int) -> (let base = ((b * 64) + (j * 4)) in (let b0 = ((((v_paddedByte s) n) total) base) in (let b1 = ((((v_paddedByte s) n) total) (base + 1)) in (let b2 = ((((v_paddedByte s) n) total) (base + 2)) in (let b3 = ((((v_paddedByte s) n) total) (base + 3)) in ((B_dData_dBits.v_bor ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl32 b0) 24)) ((B_dData_dBits.v_shl32 b1) 16))) ((B_dData_dBits.v_bor ((B_dData_dBits.v_shl32 b2) 8)) b3))))))))

# 362 "Vunac/Base/Hash.vuna"
let v_chunkWordsString = (fun (s : string) (n : int) (total : int) (b : int) -> (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 0), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 1), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 2), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 3), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 4), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 5), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 6), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 7), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 8), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 9), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 10), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 11), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 12), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 13), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 14), (Core.C_List__x58__x58_ ((((((v_wordAtString s) n) total) b) 15), Core.C_List_Nil)))))))))))))))))))))))))))))))))

# 384 "Vunac/Base/Hash.vuna"
let rec v_blocksGo = (fun (s : string) (n : int) (total : int) (k : int) (b : int) (st : int Core.t_List) -> (if (k <= 0) then st else ((((((v_blocksGo s) n) total) (k - 1)) (b + 1)) ((v_zipAdd st) ((v_compress st) ((((v_chunkWordsString s) n) total) b))))))

# 392 "Vunac/Base/Hash.vuna"
let v_sha256OfString = (fun (s : string) -> (let n = (String.length s) in (let total = (v_paddedLen n) in ((((((v_blocksGo s) n) total) (if 64 = 0 then failwith "division by zero" else total / 64)) 0) v_shaInit))))

# 38 "Vunac/Base/Hash.vuna"
let v_digestOfString = (fun (s : string) -> (v_sha256OfString s))

# 54 "Vunac/Base/Hash.vuna"
let v_digestIntOf = (fun (s : string) -> (v_digestInt (v_digestOfString s)))

# 416 "Vunac/Base/Hash.vuna"
let rec v_prehashGo = (fun (k : int) (i : int) (h0 : int) (h1 : int) (h2 : int) (h3 : int) (s : string) -> (if (k <= 0) then (String.concat "" [(string_of_int h0); ","; (string_of_int h1); ","; (string_of_int h2); ","; (string_of_int h3)]) else (let b = ((let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) + 1) in (((((((v_prehashGo (k - 1)) (i + 1)) ((h0 * 131) + b)) ((h1 * 137) + b)) ((h2 * 139) + b)) ((h3 * 149) + b)) s))))

# 412 "Vunac/Base/Hash.vuna"
let v_prehashOfString = (fun (s : string) -> (((((((v_prehashGo (String.length s)) 0) 1) 2) 3) 4) s))

# 63 "Vunac/Base/Hash.vuna"
let v_contentKey = (fun (s : string) -> (v_digestIntOf (v_prehashOfString s)))

# 435 "Vunac/Base/Hash.vuna"
let v_digitAt = (fun (v : int) (p : int) -> ((B_dData_dBits.v_band (
# 435 "Vunac/Base/Hash.vuna"
try (if p = 0 then failwith "division by zero" else v / p) with dt_at_exn -> dt_at_reraise "Vunac/Base/Hash.vuna:435:23" dt_at_exn)) 15))

# 439 "Vunac/Base/Hash.vuna"
let v_hexDigit = (fun (d : int) -> (if (d < 10) then (string_of_int d) else (Core.dtp_pack (Core.C_List__x58__x58_ ((87 + d), Core.C_List_Nil)))))

# 429 "Vunac/Base/Hash.vuna"
let v_hex8 = (fun (v : int) -> (Core.dtp_concatMany (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 268435456)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 16777216)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 1048576)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 65536)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 4096)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 256)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 16)), (Core.C_List__x58__x58_ ((v_hexDigit ((v_digitAt v) 1)), Core.C_List_Nil))))))))))))))))))

# 42 "Vunac/Base/Hash.vuna"
let v_digestHex = (fun (mc0 : t_Digest) -> (let dtb__112 = mc0 in (Core.dtp_concatMany ((B_dData_dList.v_map v_hex8) dtb__112))))

# 68 "Vunac/Base/Hash.vuna"
let v_contentAddress = (fun (s : string) -> (v_digestHex (v_digestOfString (v_prehashOfString s))))

# 76 "Vunac/Base/Hash.vuna"
let v_contentKeyAndAddress = (fun (s : string) -> (let d = (v_digestOfString (v_prehashOfString s)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (v_digestInt d); B_dData_dTuple.f_Tuple2_t2_u1 = (v_digestHex d) }))
