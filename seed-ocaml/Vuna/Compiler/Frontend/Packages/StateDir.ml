open Vuna_runtime
# 17 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pkgStateDirName = ".vuna"

# 21 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pkgStateEnv = "VUNA_PKG_STATE"

# 25 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pkgStateDirOf = (fun (pkgDir : string) (override : string) -> (if (override = "") then (String.concat "" [pkgDir; "/"; v_pkgStateDirName]) else override))

# 29 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pkgStateDirEff = (fun (dtb_u_u3 : string) (dtb_u_u6 : string) -> (Obj.repr ((fun (dtb_u_u11 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u14 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u3) v_pkgStateEnv) dtb_u_u11) in (let dtb_u_u16 = ((v_pkgStateDirOf dtb_u_u6) dtb_u_u14) in dtb_u_u16))))))

# 29 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pkgStateDirEff_u_udirect = (fun (nEnv : string) (pkgDir : string) _u_ueffTok -> (let dtb_u_u14 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) v_pkgStateEnv) _u_ueffTok) in (let dtb_u_u16 = ((v_pkgStateDirOf pkgDir) dtb_u_u14) in dtb_u_u16)))

# 44 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_modulesDirOf = (fun (stateDir : string) -> (stateDir ^ "/modules"))

# 48 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pkgModulesDirOf = (fun (stateDir : string) (pkgKey : string) -> (String.concat "" [(v_modulesDirOf stateDir); "/"; pkgKey]))

# 70 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pathIsDir = (fun (dtb_u_u21 : string) (dtb_u_u24 : string) -> (Obj.repr ((fun (dtb_u_u29 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u32 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u21) dtb_u_u24) dtb_u_u29) in (if dtb_u_u32 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u21) dtb_u_u24) dtb_u_u29) else (let dtb_u_u34 = false in dtb_u_u34)))))))

# 70 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_pathIsDir_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u32 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u32 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u34 = false in dtb_u_u34))))

# 52 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let rec v_ensureDirEff = (fun (dtb_u_u36 : string) (dtb_u_u39 : int) (dtb_u_u40 : string) -> (if (dtb_u_u39 <= 0) then (let dtb_u_u42 = 1 in (Obj.repr ((fun (dtb_u_u43 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u42)))) else (if (if (if (dtb_u_u40 = "") then true else (dtb_u_u40 = ".")) then true else (dtb_u_u40 = "/")) then (let dtb_u_u45 = 0 in (Obj.repr ((fun (dtb_u_u46 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u45)))) else (Obj.repr ((fun (dtb_u_u51 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u54 = (((v_pathIsDir_u_udirect dtb_u_u36) dtb_u_u40) dtb_u_u51) in (if dtb_u_u54 then (let dtb_u_u56 = 0 in dtb_u_u56) else (let dtb_u_u65 = ((((v_ensureDirEff_u_udirect dtb_u_u36) (dtb_u_u39 - 1)) (Base_dSource.v_parentOfPath dtb_u_u40)) dtb_u_u51) in (let dtb_u_u73 = (((v_pathIsDir_u_udirect dtb_u_u36) dtb_u_u40) dtb_u_u51) in (if dtb_u_u73 then (let dtb_u_u75 = 0 in dtb_u_u75) else (((B_dEffect_dFs.v_fsMakeDir_u_udirect dtb_u_u36) dtb_u_u40) dtb_u_u51))))))))))))
# 52 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
and v_ensureDirEff_u_udirect = (fun (nFs : string) (fuel : int) (path : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u42 = 1 in dtb_u_u42) else (if (if (if (path = "") then true else (path = ".")) then true else (path = "/")) then (let dtb_u_u45 = 0 in dtb_u_u45) else (let dtb_u_u54 = (((v_pathIsDir_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u54 then (let dtb_u_u56 = 0 in dtb_u_u56) else (let dtb_u_u65 = ((((v_ensureDirEff_u_udirect nFs) (fuel - 1)) (Base_dSource.v_parentOfPath path)) _u_ueffTok) in (let dtb_u_u73 = (((v_pathIsDir_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u73 then (let dtb_u_u75 = 0 in dtb_u_u75) else (((B_dEffect_dFs.v_fsMakeDir_u_udirect nFs) path) _u_ueffTok)))))))))

# 36 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_ensurePkgStateDirEff = (fun (dtb_u_u77 : string) (dtb_u_u78 : string) (dtb_u_u82 : string) -> (Obj.repr ((fun (dtb_u_u87 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u90 = (((v_pkgStateDirEff_u_udirect dtb_u_u78) dtb_u_u82) dtb_u_u87) in (let dtb_u_u98 = ((((v_ensureDirEff_u_udirect dtb_u_u77) ((String.length dtb_u_u90) + 2)) dtb_u_u90) dtb_u_u87) in (let dtb_u_u100 = dtb_u_u90 in dtb_u_u100)))))))

# 36 "Vuna/Compiler/Frontend/Packages/StateDir.vuna"
let v_ensurePkgStateDirEff_u_udirect = (fun (nFs : string) (nEnv : string) (pkgDir : string) _u_ueffTok -> (let dtb_u_u90 = (((v_pkgStateDirEff_u_udirect nEnv) pkgDir) _u_ueffTok) in (let dtb_u_u98 = ((((v_ensureDirEff_u_udirect nFs) ((String.length dtb_u_u90) + 2)) dtb_u_u90) _u_ueffTok) in (let dtb_u_u100 = dtb_u_u90 in dtb_u_u100))))
