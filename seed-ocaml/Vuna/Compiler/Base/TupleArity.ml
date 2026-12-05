open Vuna_runtime
type t_TupleArity = C_TupleArity_Arity2 | C_TupleArity_Arity3 | C_TupleArity_Arity4 | C_TupleArity_Arity5 | C_TupleArity_Arity6 | C_TupleArity_Arity7 | C_TupleArity_Arity8

# 23 "Vuna/Compiler/Base/TupleArity.vuna"
let v_tupleArities = (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity2, (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity3, (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity4, (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity5, (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity6, (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity7, (B_dData_dList.C_List__x58__x58_ (C_TupleArity_Arity8, B_dData_dList.C_List_Nil))))))))))))))

# 27 "Vuna/Compiler/Base/TupleArity.vuna"
let v_tupleArityInt = (fun (mc0 : t_TupleArity) -> (match mc0 with
  | C_TupleArity_Arity8 -> 8
  | C_TupleArity_Arity7 -> 7
  | C_TupleArity_Arity6 -> 6
  | C_TupleArity_Arity5 -> 5
  | C_TupleArity_Arity4 -> 4
  | C_TupleArity_Arity3 -> 3
  | C_TupleArity_Arity2 -> 2
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Compiler/Base/TupleArity.vuna"
let v_tupleArityOfInt = (fun (mc0 : int) -> (if (mc0 = 2) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity2)) else (if (mc0 = 3) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity3)) else (if (mc0 = 4) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity4)) else (if (mc0 = 5) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity5)) else (if (mc0 = 6) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity6)) else (if (mc0 = 7) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity7)) else (if (mc0 = 8) then (B_dData_dMaybe.C_Maybe_Just (C_TupleArity_Arity8)) else B_dData_dMaybe.C_Maybe_Nothing))))))))

# 48 "Vuna/Compiler/Base/TupleArity.vuna"
let v_maxTupleArity = 8

# 53 "Vuna/Compiler/Base/TupleArity.vuna"
let v_tupleFamilyName = (fun (a : t_TupleArity) -> ("Base.Data.Tuple.Tuple" ^ (string_of_int (v_tupleArityInt a))))

# 58 "Vuna/Compiler/Base/TupleArity.vuna"
let v_tupleCtorName = (fun (a : t_TupleArity) -> ("Tuple" ^ (string_of_int (v_tupleArityInt a))))

# 65 "Vuna/Compiler/Base/TupleArity.vuna"
let rec v_tupleArityOfFamilyGo = (fun (mc0 : t_TupleArity B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((v_tupleFamilyName dtb__0) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_tupleArityOfFamilyGo dtb__1) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Base/TupleArity.vuna"
let v_tupleArityOfFamily = (fun (name : string) -> ((v_tupleArityOfFamilyGo v_tupleArities) name))
