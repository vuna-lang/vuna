open Vuna_runtime
type 'a0 t_List = C_List_Nil | C_List__x58__x58_ of ('a0) * ('a0 t_List)
and t_Unit = C_Unit_MkUnit
and t__uVecFlatMarker = |
and 'a0 t_Vec = ('a0 array)
and t_Ordering = C_Ordering_LT | C_Ordering_EQ | C_Ordering_GT
and t_Named = |
and t_Row = C_Row_Nil | C_Row__x58__x58_ of (t_Row)
and t_Member = C_Member_Here | C_Member_There of (t_Member)
and t_EffUnit = C_EffUnit_MkEffUnit
and 'a0 t_Eff = Obj.t
and t_HostOp = |
and t_FieldLabel = |
and 'a0 t_Eq = C_Eq_Eq of (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool)
and 'a0 t_Ord = C_Ord_Ord of (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool) * (('a0) -> ('a0) -> bool)
and 'a0 t_Num = C_Num_Num of (('a0) -> ('a0) -> 'a0) * (('a0) -> ('a0) -> 'a0) * (('a0) -> ('a0) -> 'a0) * (('a0) -> ('a0) -> 'a0)
and 'a0 t_Neg = C_Neg_Neg of (('a0) -> 'a0)
and 'a0 t_Show = C_Show_Show of (('a0) -> string)
and 'a0 t_Functor = C_Functor_Functor of (Obj.t)
and 'a0 t_Applicative = C_Applicative_Applicative of (Obj.t) * (Obj.t) * (Obj.t)
and 'a0 t_Monad = C_Monad_Monad of (Obj.t)
and 'a0 t_Interp = C_Interp_Interp of (('a0) -> string)
and 'a0 t_FromString = C_FromString_FromString of ((string) -> 'a0)
and 'a0 t_FromInt = C_FromInt_FromInt of ((int) -> 'a0)
and 'a0 t_FromFloat = C_FromFloat_FromFloat of ((float) -> 'a0)
and ('a0, 'a1) t_HasField = C_HasField_HasField of (('a0) -> 'a1)


let dtp_unpack (s : string) =
  let rec go i acc = if i < 0 then acc else go (i - 1) (C_List__x58__x58_ (Char.code (String.unsafe_get s i), acc)) in
  go (String.length s - 1) C_List_Nil
let dtp_pack xs =
  let rec len n l = match l with C_List_Nil -> n | C_List__x58__x58_ (_, rest) -> len (n + 1) rest in
  let buf = Bytes.create (len 0 xs) in
  let rec go i l = match l with
    | C_List_Nil -> ()
    | C_List__x58__x58_ (x, rest) -> Bytes.unsafe_set buf i (Char.chr x); go (i + 1) rest
  in
  (go 0 xs; Bytes.unsafe_to_string buf)

let dtp_listOf xs = List.fold_right (fun x acc -> C_List__x58__x58_ (x, acc)) xs C_List_Nil
let dtp_ocamlOf xs =
  let rec go l = match l with C_List_Nil -> [] | C_List__x58__x58_ (x, rest) -> x :: go rest in
  go xs

let dtp_concatMany xs =
  let rec len acc l = match l with C_List_Nil -> acc | C_List__x58__x58_ (x, rest) -> len (acc + String.length x) rest in
  let n = len 0 xs in
  let buf = Bytes.create n in
  let rec put off l = match l with
    | C_List_Nil -> ()
    | C_List__x58__x58_ (x, rest) ->
      let k = String.length x in
      Bytes.blit_string x 0 buf off k;
      put (off + k) rest
  in
  (put 0 xs; Bytes.unsafe_to_string buf)

let dtp_substTemplate tmpl xs =
  let args = Array.of_list (dtp_ocamlOf xs) in
  let n = String.length tmpl and na = Array.length args in
  let rec scan_len i acc =
    if i >= n then acc
    else if tmpl.[i] = '<' then begin
      let j = ref (i + 1) and k = ref 0 in
      while !j < n && tmpl.[!j] >= '0' && tmpl.[!j] <= '9' do
        k := !k * 10 + (Char.code tmpl.[!j] - 48); incr j
      done;
      if !j < n && tmpl.[!j] = '>' && !j > i + 1 then
        if !k < na then scan_len (!j + 1) (acc + String.length args.(!k))
        else scan_len (!j + 1) (acc + (!j - i + 1))
      else scan_len (i + 1) (acc + 1)
    end else scan_len (i + 1) (acc + 1)
  in
  let out = Bytes.create (scan_len 0 0) in
  let rec fill i o =
    if i >= n then o
    else if tmpl.[i] = '<' then begin
      let j = ref (i + 1) and k = ref 0 in
      while !j < n && tmpl.[!j] >= '0' && tmpl.[!j] <= '9' do
        k := !k * 10 + (Char.code tmpl.[!j] - 48); incr j
      done;
      if !j < n && tmpl.[!j] = '>' && !j > i + 1 then
        if !k < na then begin
          let s = args.(!k) in
          Bytes.blit_string s 0 out o (String.length s);
          fill (!j + 1) (o + String.length s)
        end else begin
          let l = !j - i + 1 in
          Bytes.blit_string tmpl i out o l;
          fill (!j + 1) (o + l)
        end
      else (Bytes.set out o '<'; fill (i + 1) (o + 1))
    end else (Bytes.set out o tmpl.[i]; fill (i + 1) (o + 1))
  in
  let m = fill 0 0 in
  Bytes.sub_string out 0 m
# 303 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Bool = (C_Show_Show ((fun (mc0 : bool) -> (if mc0 then "True" else "False"))))

# 307 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Int = (C_Show_Show ((fun n -> (string_of_int n))))

# 310 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_String = (C_Show_Show ((fun s -> (dt_show_string s))))

# 319 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Unit = (C_Show_Show ((fun (mc0 : t_Unit) -> (match mc0 with
  | C_Unit_MkUnit -> "MkUnit"
  | _ -> failwith "DT: impossible branch"
))))

# 322 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Ordering = (C_Show_Show ((fun o -> (match o with
  | C_Ordering_LT -> "LT"
  | C_Ordering_EQ -> "EQ"
  | C_Ordering_GT -> "GT"
  | _ -> failwith "DT: impossible branch"
))))

# 329 "@builtin/Core.vuna"
let v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int = (C_Eq_Eq ((fun x y -> (x = y)), (fun x y -> (x <> y))))

# 333 "@builtin/Core.vuna"
let v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Int = (C_Ord_Ord ((fun x y -> (x < y)), (fun x y -> (x <= y)), (fun x y -> (x > y)), (fun x y -> (x >= y))))

# 339 "@builtin/Core.vuna"
let v_Num_u2439e30f660c6628_uCore_x36_46_x36_Int = (C_Num_Num ((fun x y -> (x + y)), (fun x y -> (x - y)), (fun x y -> (x * y)), (fun x y -> (
# 343 "@builtin/Core.vuna"
try (if y = 0 then failwith "division by zero" else x / y) with dt_at_exn -> dt_at_reraise "@builtin/Core.vuna:343:15" dt_at_exn))))

# 345 "@builtin/Core.vuna"
let v_Neg_u8fb44ba14d9cc7a5_uCore_x36_46_x36_Int = (C_Neg_Neg ((fun x -> (0 - x))))

# 348 "@builtin/Core.vuna"
let v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Float = (C_Eq_Eq ((fun x y -> (x = y)), (fun x y -> (x <> y))))

# 352 "@builtin/Core.vuna"
let v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Float = (C_Ord_Ord ((fun x y -> (x < y)), (fun x y -> (x <= y)), (fun x y -> (x > y)), (fun x y -> (x >= y))))

# 358 "@builtin/Core.vuna"
let v_Num_u2439e30f660c6628_uCore_x36_46_x36_Float = (C_Num_Num ((fun x y -> (x +. y)), (fun x y -> (x -. y)), (fun x y -> (x *. y)), (fun x y -> (x /. y))))

# 364 "@builtin/Core.vuna"
let v_Neg_u8fb44ba14d9cc7a5_uCore_x36_46_x36_Float = (C_Neg_Neg ((fun x -> (0.0 -. x))))

# 370 "@builtin/Core.vuna"
let v_Interp_ucb964ee77653e38e_uCore_x36_46_x36_String = (C_Interp_Interp ((fun s -> s)))

# 373 "@builtin/Core.vuna"
let v_FromString_u0f90348ee77e63fc_uCore_x36_46_x36_String = (C_FromString_FromString ((fun s -> s)))

# 376 "@builtin/Core.vuna"
let v_FromInt_ub6ee5d046efac113_uCore_x36_46_x36_Int = (C_FromInt_FromInt ((fun n -> n)))

# 379 "@builtin/Core.vuna"
let v_FromFloat_ue42b96b6e33e40de_uCore_x36_46_x36_Float = (C_FromFloat_FromFloat ((fun x -> x)))

# 382 "@builtin/Core.vuna"
let v_Functor_u1585bd5821564ec3_uCore_x36_46_x36_Eff_ur = (C_Functor_Functor (((Obj.magic (fun dtb_u_u55 dtb_u_u56 -> (Obj.repr ((fun (dtb_u_u57 : t_EffUnit) -> (let dtb_u_u58 = Obj.obj (dtb_u_u56) in (dtb_u_u55 (dtb_u_u58 dtb_u_u57)))))))) : Obj.t)))

# 390 "@builtin/Core.vuna"
let v_Monad_u5e9a06959043f60e_uCore_x36_46_x36_Eff_ur = (C_Monad_Monad (((Obj.magic (fun dtb_u_u62 dtb_u_u63 -> (Obj.repr ((fun (dtb_u_u64 : t_EffUnit) -> (let dtb_u_u65 = Obj.obj (dtb_u_u62) in (let dtb_u_u66 = Obj.obj ((dtb_u_u63 (dtb_u_u65 dtb_u_u64))) in (dtb_u_u66 dtb_u_u64)))))))) : Obj.t)))

# 400 "@builtin/Core.vuna"
let v_Applicative_ue2e0552ca939fe75_uCore_x36_46_x36_Eff_ur = (C_Applicative_Applicative (((Obj.magic (fun dtb_u_u69 -> (Obj.repr ((fun (dtb_u_u70 : t_EffUnit) -> dtb_u_u69))))) : Obj.t), ((Obj.magic (fun dtb_u_u73 dtb_u_u74 -> (Obj.repr ((fun (dtb_u_u75 : t_EffUnit) -> (let dtb_u_u76 = Obj.obj (dtb_u_u73) in (let dtb_u_u77 = Obj.obj (dtb_u_u74) in ((dtb_u_u76 dtb_u_u75) (dtb_u_u77 dtb_u_u75))))))))) : Obj.t), ((Obj.magic (fun dtb_u_u81 dtb_u_u82 dtb_u_u83 -> (Obj.repr ((fun (dtb_u_u84 : t_EffUnit) -> (let dtb_u_u85 = Obj.obj (dtb_u_u82) in (let dtb_u_u86 = Obj.obj (dtb_u_u83) in ((dtb_u_u81 (dtb_u_u85 dtb_u_u84)) (dtb_u_u86 dtb_u_u84))))))))) : Obj.t)))

# 215 "@builtin/Core.vuna"
let v__x61__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Eq_Eq (dtb__7, dtb__8) -> ((dtb__7 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 216 "@builtin/Core.vuna"
let v__x47__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Eq_Eq (dtb__9, dtb__10) -> ((dtb__10 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 220 "@builtin/Core.vuna"
let v__x60_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__11, dtb__12, dtb__13, dtb__14) -> ((dtb__11 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 221 "@builtin/Core.vuna"
let v__x60__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__15, dtb__16, dtb__17, dtb__18) -> ((dtb__16 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 222 "@builtin/Core.vuna"
let v__x62_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__19, dtb__20, dtb__21, dtb__22) -> ((dtb__21 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 223 "@builtin/Core.vuna"
let v__x62__x61_ = (fun _ud x0 x1 -> (match _ud with
  | C_Ord_Ord (dtb__23, dtb__24, dtb__25, dtb__26) -> ((dtb__26 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 227 "@builtin/Core.vuna"
let v__x43_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__27, dtb__28, dtb__29, dtb__30) -> ((dtb__27 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 228 "@builtin/Core.vuna"
let v__x45_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__31, dtb__32, dtb__33, dtb__34) -> ((dtb__32 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 229 "@builtin/Core.vuna"
let v__x42_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__35, dtb__36, dtb__37, dtb__38) -> ((dtb__37 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 230 "@builtin/Core.vuna"
let v__x47_ = (fun _ud x0 x1 -> (match _ud with
  | C_Num_Num (dtb__39, dtb__40, dtb__41, dtb__42) -> ((dtb__42 x0) x1)
  | _ -> failwith "DT: impossible branch"
))

# 234 "@builtin/Core.vuna"
let v_negate = (fun _ud x0 -> (match _ud with
  | C_Neg_Neg (dtb__43) -> (dtb__43 x0)
  | _ -> failwith "DT: impossible branch"
))

# 238 "@builtin/Core.vuna"
let v_show = (fun _ud x0 -> (match _ud with
  | C_Show_Show (dtb__44) -> (dtb__44 x0)
  | _ -> failwith "DT: impossible branch"
))

# 367 "@builtin/Core.vuna"
let v_Interp_ucb964ee77653e38e_ua = (fun _uctx0 -> (C_Interp_Interp ((fun x -> ((v_show _uctx0) x)))))

# 242 "@builtin/Core.vuna"
let v_fmap = (fun _ud x2 x3 -> (match _ud with
  | C_Functor_Functor (dtb__45) -> (((Obj.magic dtb__45) x2) x3)
  | _ -> failwith "DT: impossible branch"
))

# 246 "@builtin/Core.vuna"
let v_pure = (fun _ud x1 -> (match _ud with
  | C_Applicative_Applicative (dtb__46, dtb__47, dtb__48) -> ((Obj.magic dtb__46) x1)
  | _ -> failwith "DT: impossible branch"
))

# 247 "@builtin/Core.vuna"
let v_ap = (fun _ud x2 x3 -> (match _ud with
  | C_Applicative_Applicative (dtb__49, dtb__50, dtb__51) -> (((Obj.magic dtb__50) x2) x3)
  | _ -> failwith "DT: impossible branch"
))

# 248 "@builtin/Core.vuna"
let v_liftA2 = (fun _ud x3 x4 x5 -> (match _ud with
  | C_Applicative_Applicative (dtb__52, dtb__53, dtb__54) -> ((((Obj.magic dtb__54) x3) x4) x5)
  | _ -> failwith "DT: impossible branch"
))

# 252 "@builtin/Core.vuna"
let v__x62__x62__x61_ = (fun _ud x2 x3 -> (match _ud with
  | C_Monad_Monad (dtb__55) -> (((Obj.magic dtb__55) x2) x3)
  | _ -> failwith "DT: impossible branch"
))

# 256 "@builtin/Core.vuna"
let v_interp = (fun _ud x0 -> (match _ud with
  | C_Interp_Interp (dtb__56) -> (dtb__56 x0)
  | _ -> failwith "DT: impossible branch"
))

# 260 "@builtin/Core.vuna"
let v_fromString = (fun _ud (x0 : string) -> (match _ud with
  | C_FromString_FromString (dtb__57) -> (dtb__57 x0)
  | _ -> failwith "DT: impossible branch"
))

# 264 "@builtin/Core.vuna"
let v_fromInt = (fun _ud (x0 : int) -> (match _ud with
  | C_FromInt_FromInt (dtb__58) -> (dtb__58 x0)
  | _ -> failwith "DT: impossible branch"
))

# 268 "@builtin/Core.vuna"
let v_fromFloat = (fun _ud (x0 : float) -> (match _ud with
  | C_FromFloat_FromFloat (dtb__59) -> (dtb__59 x0)
  | _ -> failwith "DT: impossible branch"
))

# 272 "@builtin/Core.vuna"
let v_getField = (fun _ud x0 -> (match _ud with
  | C_HasField_HasField (dtb__60) -> (dtb__60 x0)
  | _ -> failwith "DT: impossible branch"
))

# 57 "@builtin/Core.vuna"
let v_not = (fun (mc0 : bool) -> (if mc0 then false else true))

# 62 "@builtin/Core.vuna"
let v_and = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then mc1 else false))

# 67 "@builtin/Core.vuna"
let v_or = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then true else mc1))

# 72 "@builtin/Core.vuna"
let v_xor = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then (v_not mc1) else mc1))

# 77 "@builtin/Core.vuna"
let v_bool = (fun mc0 mc1 (mc2 : bool) -> (if mc2 then mc1 else mc0))

# 87 "@builtin/Core.vuna"
let v_plus = bi_natAdd

# 91 "@builtin/Core.vuna"
let v_minus = bi_natSub

# 95 "@builtin/Core.vuna"
let v_mult = bi_natMul

# 99 "@builtin/Core.vuna"
let v_toInt = bi_natToInt

# 313 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Nat = (C_Show_Show ((fun n -> (string_of_int (v_toInt n)))))

# 113 "@builtin/Core.vuna"
let v_finToNat = (fun (mc0 : int) -> (let dtnat__61 = mc0 in (if (dtnat__61 = 0) then 0 else (let dtb__62 = (dtnat__61 - 1) in (bi_natSucc (bi_natToInt dtb__62))))))

# 316 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Fin_un = (C_Show_Show ((fun j -> (string_of_int (bi_natToInt j)))))

# 131 "@builtin/Core.vuna"
let[@tail_mod_cons] rec v_vecToList = (fun mc0 -> (if ((bi_eq_int (Array.length mc0)) 0) then C_List_Nil else (let dtb__63 = ((Array.get mc0) 0) in (let dtb__64 = ((dtp_arrayRemoveAt mc0) 0) in (C_List__x58__x58_ (dtb__63, (v_vecToList dtb__64)))))))

# 172 "@builtin/Core.vuna"
let v_effPrim = (fun dtb_u_u261 -> (Obj.repr (dtb_u_u261)))

# 172 "@builtin/Core.vuna"
let v_effPrim_u_udirect = (fun f _u_ueffTok -> ((Obj.magic (Obj.repr (f))) _u_ueffTok))

# 176 "@builtin/Core.vuna"
let v_runThunk = (fun e -> (let dtb__65 = Obj.obj (e) in dtb__65))

# 182 "@builtin/Core.vuna"
let v_effThunk = v_runThunk

# 186 "@builtin/Core.vuna"
let v_runEff = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 190 "@builtin/Core.vuna"
let v_effRun = v_runEff

# 194 "@builtin/Core.vuna"
let v_runPure = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 198 "@builtin/Core.vuna"
let v_runMain = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 202 "@builtin/Core.vuna"
let v_weaken = (fun comp -> (v_effPrim (v_effThunk comp)))

# 202 "@builtin/Core.vuna"
let v_weaken_u_udirect = (fun comp _u_ueffTok -> ((v_effPrim_u_udirect (v_effThunk comp)) _u_ueffTok))

# 279 "@builtin/Core.vuna"
let rec v_showParts = (fun _uctx0 mc0 -> (match mc0 with
  | C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | C_List_Nil -> (((v_show _uctx0) dtb__66) ^ "]")
  | _ -> (String.concat "" [((v_show _uctx0) dtb__66); ", "; ((v_showParts _uctx0) dtb__67)])
)
  | C_List_Nil -> "]"
  | _ -> failwith "DT: impossible branch"
))

# 283 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_List_ua = (fun _uctx0 -> (C_Show_Show ((fun xs -> ("[" ^ ((v_showParts _uctx0) xs))))))

# 286 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Vec_un_ua = (fun _uctx0 -> (C_Show_Show ((fun xs -> ((v_show (v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_List_ua _uctx0)) (v_vecToList xs))))))

# 292 "@builtin/Core.vuna"
let rec v_showArrayParts = (fun _uctx0 xs (i : int) (k : int) -> (if (k <= 0) then "]" else (if (k = 1) then (((v_show _uctx0) (
# 296 "@builtin/Core.vuna"
try ((Array.get xs) i) with dt_at_exn -> dt_at_reraise "@builtin/Core.vuna:296:11" dt_at_exn)) ^ "]") else (String.concat "" [((v_show _uctx0) (
# 298 "@builtin/Core.vuna"
try ((Array.get xs) i) with dt_at_exn -> dt_at_reraise "@builtin/Core.vuna:298:11" dt_at_exn)); ", "; ((((v_showArrayParts _uctx0) xs) (i + 1)) (k - 1))]))))

# 300 "@builtin/Core.vuna"
let v_Show_u3e145ddacaf73fcb_uCore_x36_46_x36_Array_ua = (fun _uctx0 -> (C_Show_Show ((fun xs -> ("[" ^ ((((v_showArrayParts _uctx0) xs) 0) (Array.length xs)))))))

# 421 "@builtin/Core.vuna"
let v_sendCoreId = (fun (dtb_u_u306 : string) (dtb_u_u307 : string) (dtb_u_u308 : int) (dtb_u_u309 : int) dtb_u_u310 -> (Obj.repr ((fun (dtb_u_u311 : t_EffUnit) -> ((((((fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v)))) dtb_u_u306) dtb_u_u307) dtb_u_u308) dtb_u_u309) dtb_u_u310)))))

# 421 "@builtin/Core.vuna"
let v_sendCoreId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) o _u_ueffTok -> ((((((fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v)))) key) name) keyId) nameId) o))

# 425 "@builtin/Core.vuna"
let v_handleCoreId = (fun (dtb_u_u318 : string) (dtb_u_u319 : string) (dtb_u_u320 : int) (dtb_u_u321 : int) dtb_u_u322 dtb_u_u323 dtb_u_u324 -> (Obj.repr ((fun (dtb_u_u325 : t_EffUnit) -> (let dtb_u_u326 = Obj.obj (dtb_u_u324) in ((((((((dtp_effect_handle_id dtb_u_u318) dtb_u_u319) dtb_u_u320) dtb_u_u321) dtb_u_u322) dtb_u_u323) dtb_u_u326) dtb_u_u325))))))

# 425 "@builtin/Core.vuna"
let v_handleCoreId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> (let dtb_u_u326 = Obj.obj (comp) in ((((((((dtp_effect_handle_id key) name) keyId) nameId) ret) opH) dtb_u_u326) _u_ueffTok)))

# 434 "@builtin/Core.vuna"
let v_handleCoreAtId = (fun (dtb_u_u333 : string) (dtb_u_u334 : string) (dtb_u_u335 : int) (dtb_u_u336 : int) dtb_u_u337 dtb_u_u338 dtb_u_u339 -> (Obj.repr ((fun (dtb_u_u340 : t_EffUnit) -> (let dtb_u_u341 = Obj.obj (dtb_u_u339) in ((((((((dtp_effect_handle_id dtb_u_u333) dtb_u_u334) dtb_u_u335) dtb_u_u336) dtb_u_u337) dtb_u_u338) dtb_u_u341) dtb_u_u340))))))

# 434 "@builtin/Core.vuna"
let v_handleCoreAtId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> (let dtb_u_u341 = Obj.obj (comp) in ((((((((dtp_effect_handle_id key) name) keyId) nameId) ret) opH) dtb_u_u341) _u_ueffTok)))
