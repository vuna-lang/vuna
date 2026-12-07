open Vuna_runtime
# 25 "Vunac/Loader/ContentAddress.vuna"
let v_addrSchema = "vuna-addr 1"

# 29 "Vunac/Loader/ContentAddress.vuna"
let v_hashHex = (fun (s : string) -> (Base_dHash.v_digestHex (Base_dHash.v_digestOfString s)))

# 33 "Vunac/Loader/ContentAddress.vuna"
let v_addrOf = (fun (parts : string Core.t_List) -> (v_hashHex ((Base_dEncoding.v_encTop (Base_dEncoding.v_encList Base_dEncoding.v_encStr)) (Core.C_List__x58__x58_ (v_addrSchema, parts)))))

# 46 "Vunac/Loader/ContentAddress.vuna"
let v_importNameOf = (fun (mc0 : Frontend_dAst.t_Import) -> (match mc0 with
  | { Frontend_dAst.f_Import_importName = dtb__0; Frontend_dAst.f_Import_importIsQualified = dtb__1; Frontend_dAst.f_Import_importAlias = dtb__2; Frontend_dAst.f_Import_importRef = dtb__3 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vunac/Loader/ContentAddress.vuna"
let v_exportItemDep = (fun (mc0 : Frontend_dAst.t_ExportItem) -> (match mc0 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__4, dtb__5, dtb__6) -> (Core.C_List__x58__x58_ (dtb__4, Core.C_List_Nil))
  | Frontend_dAst.C_ExportItem_XModule (dtb__7, dtb__8) -> (Core.C_List__x58__x58_ (dtb__7, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 57 "Vunac/Loader/ContentAddress.vuna"
let[@tail_mod_cons] rec v_dedupNames = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (if ((B_dData_dList.v_memName dtb__9) dtb__10) then (v_dedupNames dtb__10) else (Core.C_List__x58__x58_ (dtb__9, (v_dedupNames dtb__10))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vunac/Loader/ContentAddress.vuna"
let v_importNamesOfHeader = (fun (imports : Frontend_dAst.t_Import Core.t_List) (reexports : Frontend_dAst.t_ExportItem Core.t_List) -> (v_dedupNames ((B_dData_dList.v_append ((B_dData_dList.v_map v_importNameOf) imports)) ((B_dData_dList.v_concatMap v_exportItemDep) reexports))))
