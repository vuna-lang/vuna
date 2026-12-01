open Vuna_runtime
# 17 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pkgStateDirName = ".vuna"

# 21 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pkgStateEnv = "VUNA_PKG_STATE"

# 25 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pkgStateDirOf = (fun (pkgDir : string) (override : string) -> (if (override = "") then (String.concat "" [pkgDir; "/"; v_pkgStateDirName]) else override))

# 29 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pkgStateDirEff = (fun (dtb_u_u3 : string) (dtb_u_u6 : string) -> (Obj.repr ((fun (dtb_u_u11 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u14 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u3) v_pkgStateEnv) dtb_u_u11) in (let dtb_u_u16 = ((v_pkgStateDirOf dtb_u_u6) dtb_u_u14) in dtb_u_u16))))))

# 29 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pkgStateDirEff_u_udirect = (fun (nEnv : string) (pkgDir : string) _u_ueffTok -> (let dtb_u_u14 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) v_pkgStateEnv) _u_ueffTok) in (let dtb_u_u16 = ((v_pkgStateDirOf pkgDir) dtb_u_u14) in dtb_u_u16)))

# 44 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_ifaceDirOf = (fun (stateDir : string) -> (stateDir ^ "/iface"))

# 48 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_coreDirOf = (fun (stateDir : string) -> (stateDir ^ "/core"))

# 70 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pathIsDir = (fun (dtb_u_u20 : string) (dtb_u_u23 : string) -> (Obj.repr ((fun (dtb_u_u28 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u31 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u20) dtb_u_u23) dtb_u_u28) in (if dtb_u_u31 then ((Obj.magic ((B_dEffect_dFs.v_fsIsDirectory dtb_u_u20) dtb_u_u23)) dtb_u_u28) else (let dtb_u_u33 = false in dtb_u_u33)))))))

# 70 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_pathIsDir_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u31 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u31 then ((Obj.magic ((B_dEffect_dFs.v_fsIsDirectory nFs) path)) _u_ueffTok) else (let dtb_u_u33 = false in dtb_u_u33))))

# 52 "Vuna/Compiler/Frontend/Packages/State.vuna"
let rec v_ensureDirEff = (fun (dtb_u_u35 : string) (dtb_u_u38 : int) (dtb_u_u39 : string) -> (if (dtb_u_u38 <= 0) then (let dtb_u_u41 = 1 in (Obj.repr ((fun (dtb_u_u42 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u41)))) else (if (if (if (dtb_u_u39 = "") then true else (dtb_u_u39 = ".")) then true else (dtb_u_u39 = "/")) then (let dtb_u_u44 = 0 in (Obj.repr ((fun (dtb_u_u45 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u44)))) else (Obj.repr ((fun (dtb_u_u50 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u53 = (((v_pathIsDir_u_udirect dtb_u_u35) dtb_u_u39) dtb_u_u50) in (if dtb_u_u53 then (let dtb_u_u55 = 0 in dtb_u_u55) else (let dtb_u_u64 = ((((v_ensureDirEff_u_udirect dtb_u_u35) (dtb_u_u38 - 1)) (Base_dSource.v_parentOfPath dtb_u_u39)) dtb_u_u50) in (let dtb_u_u72 = (((v_pathIsDir_u_udirect dtb_u_u35) dtb_u_u39) dtb_u_u50) in (if dtb_u_u72 then (let dtb_u_u74 = 0 in dtb_u_u74) else ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir dtb_u_u35) dtb_u_u39)) dtb_u_u50))))))))))))
# 52 "Vuna/Compiler/Frontend/Packages/State.vuna"
and v_ensureDirEff_u_udirect = (fun (nFs : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u41 = 1 in dtb_u_u41) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u44 = 0 in dtb_u_u44) else (let dtb_u_u53 = (((v_pathIsDir_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u53 then (let dtb_u_u55 = 0 in dtb_u_u55) else (let dtb_u_u64 = ((((v_ensureDirEff_u_udirect nFs) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in (let dtb_u_u72 = (((v_pathIsDir_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u72 then (let dtb_u_u74 = 0 in dtb_u_u74) else ((Obj.magic ((B_dEffect_dFs.v_fsMakeDir nFs) path)) _u_ueffTok)))))))))

# 36 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_ensurePkgStateDirEff = (fun (dtb_u_u76 : string) (dtb_u_u77 : string) (dtb_u_u81 : string) -> (Obj.repr ((fun (dtb_u_u86 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u89 = (((v_pkgStateDirEff_u_udirect dtb_u_u77) dtb_u_u81) dtb_u_u86) in (let dtb_u_u97 = ((((v_ensureDirEff_u_udirect dtb_u_u76) ((String.length dtb_u_u89) + 2)) dtb_u_u89) dtb_u_u86) in (let dtb_u_u99 = dtb_u_u89 in dtb_u_u99)))))))

# 36 "Vuna/Compiler/Frontend/Packages/State.vuna"
let v_ensurePkgStateDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (pkgDir : string) _u_ueffTok -> (let dtb_u_u89 = (((v_pkgStateDirEff_u_udirect nEnv) pkgDir) _u_ueffTok) in (let dtb_u_u97 = ((((v_ensureDirEff_u_udirect nFs) ((String.length dtb_u_u89) + 2)) dtb_u_u89) _u_ueffTok) in (let dtb_u_u99 = dtb_u_u89 in dtb_u_u99))))
