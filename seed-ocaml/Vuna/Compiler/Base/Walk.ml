open Vuna_runtime
# 18 "Vuna/Compiler/Base/Walk.vuna"
let v_walkFuelExhausted = (fun (what : string) -> (
# 18 "Vuna/Compiler/Base/Walk.vuna"
try ((fun msg -> failwith msg) (String.concat "" ["vuna: internal: "; what; " fuel exhausted"])) with dt_at_exn -> dt_at_reraise "Vuna/Compiler/Base/Walk.vuna:18:26" dt_at_exn))

# 73 "Vuna/Compiler/Base/Walk.vuna"
let v_pathExistsDir = (fun (dtb_u_u3 : string) (dtb_u_u6 : string) -> (Obj.repr ((fun (dtb_u_u11 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u14 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u3) dtb_u_u6) dtb_u_u11) in (if dtb_u_u14 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u3) dtb_u_u6) dtb_u_u11) else (let dtb_u_u16 = false in dtb_u_u16)))))))

# 73 "Vuna/Compiler/Base/Walk.vuna"
let v_pathExistsDir_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u14 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u14 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u16 = false in dtb_u_u16))))

# 81 "Vuna/Compiler/Base/Walk.vuna"
let rec v_concatMapEff = (fun dtb_u_u21 dtb_u_u22 -> (match dtb_u_u22 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u23, dtb_u_u24) -> (Obj.repr ((fun (dtb_u_u29 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u30 = Obj.obj ((dtb_u_u21 dtb_u_u23)) in (let dtb_u_u32 = (dtb_u_u30 dtb_u_u29) in (let dtb_u_u40 = (((v_concatMapEff_u_udirect dtb_u_u21) dtb_u_u24) dtb_u_u29) in (let dtb_u_u42 = ((B_dData_dList.v_append dtb_u_u32) dtb_u_u40) in dtb_u_u42)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u45 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u46 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u45))))
  | _ -> failwith "DT: impossible branch"
))
# 81 "Vuna/Compiler/Base/Walk.vuna"
and v_concatMapEff_u_udirect = (fun mc0 mc1 _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u23, dtb_u_u24) -> (let dtb_u_u30 = Obj.obj ((mc0 dtb_u_u23)) in (let dtb_u_u32 = (dtb_u_u30 _u_ueffTok) in (let dtb_u_u40 = (((v_concatMapEff_u_udirect mc0) dtb_u_u24) _u_ueffTok) in (let dtb_u_u42 = ((B_dData_dList.v_append dtb_u_u32) dtb_u_u40) in dtb_u_u42))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u45 = B_dData_dList.C_List_Nil in dtb_u_u45)
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Compiler/Base/Walk.vuna"
let rec v_collectGo = (fun (dtb_u_u47 : string) (dtb_u_u50 : (string) -> bool) (dtb_u_u51 : (string) -> bool) (dtb_u_u52 : int) (dtb_u_u53 : Base_dGitIgnore.t_IgnoreContext) (dtb_u_u54 : string) (dtb_u_u55 : string) -> (if (dtb_u_u52 <= 0) then (v_walkFuelExhausted "directory walk") else (Obj.repr ((fun (dtb_u_u60 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u63 = (((((Base_dGitIgnore.v_loadIgnoreFile_u_udirect dtb_u_u47) dtb_u_u54) ((Base_dGitIgnore.v_ignorePathOf dtb_u_u53) dtb_u_u55)) dtb_u_u53) dtb_u_u60) in (let dtb_u_u71 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u47) dtb_u_u54) dtb_u_u60) in (((v_concatMapEff_u_udirect (((((((v_walkName dtb_u_u47) dtb_u_u50) dtb_u_u51) (dtb_u_u52 - 1)) dtb_u_u63) dtb_u_u54) dtb_u_u55)) dtb_u_u71) dtb_u_u60))))))))
# 48 "Vuna/Compiler/Base/Walk.vuna"
and v_walkName = (fun (dtb_u_u72 : string) (dtb_u_u75 : (string) -> bool) (dtb_u_u76 : (string) -> bool) (dtb_u_u77 : int) (dtb_u_u78 : Base_dGitIgnore.t_IgnoreContext) (dtb_u_u79 : string) (dtb_u_u80 : string) (dtb_u_u81 : string) -> (if (dtb_u_u77 <= 0) then (v_walkFuelExhausted "directory walk") else (if (dtb_u_u81 = ".") then (let dtb_u_u83 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u84 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u83)))) else (if (dtb_u_u81 = "..") then (let dtb_u_u86 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u87 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u86)))) else (if (dtb_u_u81 = ".git") then (let dtb_u_u89 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u90 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u89)))) else (if (dtb_u_u75 dtb_u_u81) then (let dtb_u_u92 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u93 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u92)))) else (let dtb_u_u94 = (if (dtb_u_u80 = "") then dtb_u_u81 else (String.concat "" [dtb_u_u80; "/"; dtb_u_u81])) in (if (((Base_dGitIgnore.v_isIgnored dtb_u_u78) dtb_u_u94) false) then (let dtb_u_u96 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u97 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u96)))) else (let dtb_u_u98 = (String.concat "" [dtb_u_u79; "/"; dtb_u_u81]) in (Obj.repr ((fun (dtb_u_u103 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u106 = (((v_pathExistsDir_u_udirect dtb_u_u72) dtb_u_u98) dtb_u_u103) in (if dtb_u_u106 then (if (((Base_dGitIgnore.v_isIgnored dtb_u_u78) dtb_u_u94) true) then (let dtb_u_u108 = B_dData_dList.C_List_Nil in dtb_u_u108) else ((((((((v_collectGo_u_udirect dtb_u_u72) dtb_u_u75) dtb_u_u76) dtb_u_u77) dtb_u_u78) dtb_u_u98) dtb_u_u94) dtb_u_u103)) else (if (dtb_u_u76 dtb_u_u81) then (let dtb_u_u111 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u98, B_dData_dList.C_List_Nil)) in dtb_u_u111) else (let dtb_u_u114 = B_dData_dList.C_List_Nil in dtb_u_u114))))))))))))))))
# 37 "Vuna/Compiler/Base/Walk.vuna"
and v_collectGo_u_udirect = (fun (nFs : string) (skipDir : (string) -> bool) (keep : (string) -> bool) (fuel : int) (ctx : Base_dGitIgnore.t_IgnoreContext) (dir : string) (rel : string) _u_ueffTok -> (if (fuel <= 0) then ((Obj.magic (v_walkFuelExhausted "directory walk")) _u_ueffTok) else (let dtb_u_u63 = (((((Base_dGitIgnore.v_loadIgnoreFile_u_udirect nFs) dir) ((Base_dGitIgnore.v_ignorePathOf ctx) rel)) ctx) _u_ueffTok) in (let dtb_u_u71 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) dir) _u_ueffTok) in (((v_concatMapEff_u_udirect (((((((v_walkName nFs) skipDir) keep) (fuel - 1)) dtb_u_u63) dir) rel)) dtb_u_u71) _u_ueffTok)))))
# 48 "Vuna/Compiler/Base/Walk.vuna"
and v_walkName_u_udirect = (fun (nFs : string) (skipDir : (string) -> bool) (keep : (string) -> bool) (fuel : int) (ctx : Base_dGitIgnore.t_IgnoreContext) (dir : string) (rel : string) (name : string) _u_ueffTok -> (if (fuel <= 0) then ((Obj.magic (v_walkFuelExhausted "directory walk")) _u_ueffTok) else (if (name = ".") then (let dtb_u_u83 = B_dData_dList.C_List_Nil in dtb_u_u83) else (if (name = "..") then (let dtb_u_u86 = B_dData_dList.C_List_Nil in dtb_u_u86) else (if (name = ".git") then (let dtb_u_u89 = B_dData_dList.C_List_Nil in dtb_u_u89) else (if (skipDir name) then (let dtb_u_u92 = B_dData_dList.C_List_Nil in dtb_u_u92) else (let dtb_u_u94 = (if (rel = "") then name else (String.concat "" [rel; "/"; name])) in (if (((Base_dGitIgnore.v_isIgnored ctx) dtb_u_u94) false) then (let dtb_u_u96 = B_dData_dList.C_List_Nil in dtb_u_u96) else (let dtb_u_u98 = (String.concat "" [dir; "/"; name]) in (let dtb_u_u106 = (((v_pathExistsDir_u_udirect nFs) dtb_u_u98) _u_ueffTok) in (if dtb_u_u106 then (if (((Base_dGitIgnore.v_isIgnored ctx) dtb_u_u94) true) then (let dtb_u_u108 = B_dData_dList.C_List_Nil in dtb_u_u108) else ((((((((v_collectGo_u_udirect nFs) skipDir) keep) fuel) ctx) dtb_u_u98) dtb_u_u94) _u_ueffTok)) else (if (keep name) then (let dtb_u_u111 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u98, B_dData_dList.C_List_Nil)) in dtb_u_u111) else (let dtb_u_u114 = B_dData_dList.C_List_Nil in dtb_u_u114)))))))))))))

# 23 "Vuna/Compiler/Base/Walk.vuna"
let v_collectFilesEff = (fun (dtb_u_u116 : string) (dtb_u_u119 : (string) -> bool) (dtb_u_u120 : (string) -> bool) (dtb_u_u121 : string) -> (Obj.repr ((fun (dtb_u_u126 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u129 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u116) dtb_u_u121) dtb_u_u126) in (let dtb_u_u135 = Obj.obj ((if dtb_u_u129 then ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u116) dtb_u_u121) else (let dtb_u_u138 = false in (Obj.repr ((fun (dtb_u_u139 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u138)))))) in (let dtb_u_u140 = (dtb_u_u135 dtb_u_u126) in (if (if dtb_u_u129 then dtb_u_u140 else false) then (let dtb_u_u148 = (((Base_dGitIgnore.v_ignoreContextEff_u_udirect dtb_u_u116) dtb_u_u121) dtb_u_u126) in ((((((((v_collectGo_u_udirect dtb_u_u116) dtb_u_u119) dtb_u_u120) 1048576) dtb_u_u148) dtb_u_u121) "") dtb_u_u126)) else (let dtb_u_u150 = B_dData_dList.C_List_Nil in dtb_u_u150)))))))))

# 23 "Vuna/Compiler/Base/Walk.vuna"
let v_collectFilesEff_u_udirect = (fun (nFs : string) (skipDir : (string) -> bool) (keep : (string) -> bool) (root : string) _u_ueffTok -> (let dtb_u_u129 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) root) _u_ueffTok) in (let dtb_u_u135 = Obj.obj ((if dtb_u_u129 then ((B_dEffect_dFs.v_fsIsDirectory nFs) root) else (let dtb_u_u138 = false in (Obj.repr ((fun (dtb_u_u139 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u138)))))) in (let dtb_u_u140 = (dtb_u_u135 _u_ueffTok) in (if (if dtb_u_u129 then dtb_u_u140 else false) then (let dtb_u_u148 = (((Base_dGitIgnore.v_ignoreContextEff_u_udirect nFs) root) _u_ueffTok) in ((((((((v_collectGo_u_udirect nFs) skipDir) keep) 1048576) dtb_u_u148) root) "") _u_ueffTok)) else (let dtb_u_u150 = B_dData_dList.C_List_Nil in dtb_u_u150))))))

# 90 "Vuna/Compiler/Base/Walk.vuna"
let v_mapEff = (fun dtb_u_u155 dtb_u_u156 -> ((v_concatMapEff (fun dtb_u_u157 -> (Obj.repr ((fun (dtb_u_u162 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u163 = Obj.obj ((dtb_u_u155 dtb_u_u157)) in (let dtb_u_u165 = (dtb_u_u163 dtb_u_u162) in (let dtb_u_u167 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u165, B_dData_dList.C_List_Nil)) in dtb_u_u167)))))))) dtb_u_u156))

# 90 "Vuna/Compiler/Base/Walk.vuna"
let v_mapEff_u_udirect = (fun f xs _u_ueffTok -> (((v_concatMapEff_u_udirect (fun dtb_u_u157 -> (Obj.repr ((fun (dtb_u_u162 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u163 = Obj.obj ((f dtb_u_u157)) in (let dtb_u_u165 = (dtb_u_u163 dtb_u_u162) in (let dtb_u_u167 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u165, B_dData_dList.C_List_Nil)) in dtb_u_u167)))))))) xs) _u_ueffTok))

# 97 "Vuna/Compiler/Base/Walk.vuna"
let v_maybeToListEff = (fun dtb_u_u171 -> (match dtb_u_u171 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u172) -> (let dtb_u_u174 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u172, B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u175 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u174))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u177 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u178 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u177))))
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Base/Walk.vuna"
let v_maybeToListEff_u_udirect = (fun mc0 _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u172) -> (let dtb_u_u174 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u172, B_dData_dList.C_List_Nil)) in dtb_u_u174)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u177 = B_dData_dList.C_List_Nil in dtb_u_u177)
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Base/Walk.vuna"
let v_mapMaybeEff = (fun dtb_u_u182 dtb_u_u183 -> ((v_concatMapEff (fun dtb_u_u184 -> (Obj.repr ((fun (dtb_u_u189 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u190 = Obj.obj ((dtb_u_u182 dtb_u_u184)) in ((v_maybeToListEff_u_udirect (dtb_u_u190 dtb_u_u189)) dtb_u_u189))))))) dtb_u_u183))

# 94 "Vuna/Compiler/Base/Walk.vuna"
let v_mapMaybeEff_u_udirect = (fun f xs _u_ueffTok -> (((v_concatMapEff_u_udirect (fun dtb_u_u184 -> (Obj.repr ((fun (dtb_u_u189 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u190 = Obj.obj ((f dtb_u_u184)) in ((v_maybeToListEff_u_udirect (dtb_u_u190 dtb_u_u189)) dtb_u_u189))))))) xs) _u_ueffTok))
