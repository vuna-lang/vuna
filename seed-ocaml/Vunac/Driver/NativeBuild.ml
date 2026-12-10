open Vuna_runtime
# 22 "Vunac/Driver/NativeBuild.vuna"
let v_nativeBuildScript = (fun (name : string) (files : string Core.t_List) -> (let sources = ((B_dData_dString.v_join " ") files) in (let total = (string_of_int (B_dData_dList.v_length files)) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\nOUT=\"\"\nif [ $# -gt 0 ]; then OUT=\"$1\"; fi\nif [ -z \"$OUT\" ]; then OUT=\"bin/"; name; "\"; fi\nmkdir -p \"$(dirname \"$OUT\")\"\nSOURCES=\""; sources; "\"\nOBJECTS=\"\"\nCOMPILED=0\nTOTAL="; total; "\nfor src in $SOURCES; do\n  obj=\"build/$src.o\"\n  hf=\"build/$src.hash\"\n  h=$(cksum < \"$src\")\n  old=\"\"\n  if [ -f \"$hf\" ]; then old=$(cat \"$hf\"); fi\n  if [ -f \"$obj\" ] && [ \"$old\" = \"$h\" ]; then :; else\n    mkdir -p \"$(dirname \"$obj\")\"\n    cc -c -o \"$obj\" \"$src\"\n    printf '%s\\n' \"$h\" > \"$hf\"\n    COMPILED=$((COMPILED + 1))\n  fi\n  OBJECTS=\"$OBJECTS $obj\"\ndone\necho \"native-build: compiled $COMPILED of $TOTAL\"\ncc -static -nostdlib -no-pie -Wl,--build-id=none -o \"$OUT\" $OBJECTS\n"]))))

# 30 "Vunac/Driver/NativeBuild.vuna"
let v_writeNativeToDir = (fun (dtb_u_u5 : string) (dtb_u_u6 : string) (dtb_u_u7 : string) (dtb_u_u8 : string) (dtb_u_u14 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u15 : string) (dtb_u_u16 : bool) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (Obj.repr ((fun dtb_u_u23 -> (let dtb_u_u26 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u5) dtb_u_u7) dtb_u_u8) dtb_u_u14) "native") dtb_u_u15) dtb_u_u16) dtb_u_u17) dtb_u_u23) in (match dtb_u_u26 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u27) -> (let dtb_u_u29 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u27)) in dtb_u_u29)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u39 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u5) (dtb_u_u17 ^ "/build.sh")) ((v_nativeBuildScript dtb_u_u18) (B_dData_dTuple_dOps.v_firstOf dtb_u_u31))) dtb_u_u23) in (let dtb_u_u41 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_firstOf dtb_u_u31)))) in dtb_u_u41))
  | _ -> failwith "DT: impossible branch"
))))))

# 30 "Vunac/Driver/NativeBuild.vuna"
let v_writeNativeToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (name : string) _u_ueffTok -> (let dtb_u_u26 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) "native") entry) printResult) outDir) _u_ueffTok) in (match dtb_u_u26 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u27) -> (let dtb_u_u29 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u27)) in dtb_u_u29)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u31) -> (let dtb_u_u39 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (outDir ^ "/build.sh")) ((v_nativeBuildScript name) (B_dData_dTuple_dOps.v_firstOf dtb_u_u31))) _u_ueffTok) in (let dtb_u_u41 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_length (B_dData_dTuple_dOps.v_firstOf dtb_u_u31)))) in dtb_u_u41))
  | _ -> failwith "DT: impossible branch"
)))

# 42 "Vunac/Driver/NativeBuild.vuna"
let v_buildNativeToDir = (fun (dtb_u_u43 : string) (dtb_u_u44 : string) (dtb_u_u45 : string) (dtb_u_u46 : string) (dtb_u_u52 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u53 : string) (dtb_u_u54 : bool) (dtb_u_u55 : string) (dtb_u_u56 : string) -> (Obj.repr ((fun dtb_u_u61 -> (let dtb_u_u64 = ((((((((((v_writeNativeToDir_u_udirect dtb_u_u43) dtb_u_u44) dtb_u_u45) dtb_u_u46) dtb_u_u52) dtb_u_u53) dtb_u_u54) dtb_u_u55) dtb_u_u56) dtb_u_u61) in (match dtb_u_u64 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u65) -> (let dtb_u_u67 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u65)) in dtb_u_u67)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u69) -> (let dtb_u_u77 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u43) dtb_u_u46) (dtb_u_u55 ^ "/bin")) dtb_u_u61) in (let dtb_u_u85 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u46) dtb_u_u55) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) dtb_u_u61) in (if (dtb_u_u85 = 0) then (let dtb_u_u87 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u87) else (let dtb_u_u90 = (Base_dDiagnostic.v_err (String.concat "" ["native link failed: `sh build.sh` exited "; (string_of_int dtb_u_u85); " in "; dtb_u_u55])) in dtb_u_u90))))
  | _ -> failwith "DT: impossible branch"
))))))

# 42 "Vunac/Driver/NativeBuild.vuna"
let v_buildNativeToDir_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (name : string) _u_ueffTok -> (let dtb_u_u64 = ((((((((((v_writeNativeToDir_u_udirect nFs) nConsole) nEnv) nProcess) ctx) entry) printResult) outDir) name) _u_ueffTok) in (match dtb_u_u64 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u65) -> (let dtb_u_u67 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u65)) in dtb_u_u67)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u69) -> (let dtb_u_u77 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u85 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) outDir) (Core.C_List__x58__x58_ ("sh", (Core.C_List__x58__x58_ ("build.sh", Core.C_List_Nil))))) _u_ueffTok) in (if (dtb_u_u85 = 0) then (let dtb_u_u87 = (Base_dDiagnostic.C_Check_OkC (0)) in dtb_u_u87) else (let dtb_u_u90 = (Base_dDiagnostic.v_err (String.concat "" ["native link failed: `sh build.sh` exited "; (string_of_int dtb_u_u85); " in "; outDir])) in dtb_u_u90))))
  | _ -> failwith "DT: impossible branch"
)))
