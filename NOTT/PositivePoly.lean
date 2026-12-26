import NOTT.IntegerPoly

/- A sign checker for integer polynomials in nonnegative arguments.
   The proof obligation for the arguments is left to the caller.
   The closed coefficient check is carried out by kernel reduction. -/
namespace IZ
set_option autoImplicit false

def good : Env → Prop
  | [] => True
  | x::xs => 0 ≤ x ∧ good xs

def signed (p : Poly) := p.all (fun t => decide (0 ≤ t.2))

theorem variable_good {e : Env} (h : good e) (i : Nat) : 0 ≤ e[i]?.getD 0 := by
  induction e generalizing i with
  | nil => simp
  | cons x xs ih =>
    rw [good] at h
    cases i
    · simpa using h.1
    · simpa using ih h.2 _

theorem nonnegative {e : Env} (h : good e) (k : Key) : 0 ≤ mon e k := by
  induction k with
  | nil => simp [mon]
  | cons i ks ih => exact Int.mul_nonneg (variable_good h i) ih

theorem eval_pos {e : Env} {p : Poly} (h : good e) (ok : signed p = true) : 0 ≤ run e p := by
  induction p with
  | nil => exact Int.le_refl _
  | cons z ps ih =>
    obtain ⟨k,v⟩ := z
    simp only [signed,List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at ok
    exact Int.add_nonneg (Int.mul_nonneg ok.1 (nonnegative h k)) (ih ok.2)

theorem order (e : Env) (a b : Term)
    (ok : signed (collect [] (nf (.sub b a)))=true) (h : good e) : val e a ≤ val e b := by
  have t := eval_pos h ok
  rw [run_collect,correct,val,run] at t
  omega
end IZ

namespace IZ.Sign

open Lean Meta Elab Tactic

private partial def readTerm (t : Expr) : StateT (Array Expr) MetaM Expr := do
  let t := t.consumeMData
  for (op,con) in [(``HAdd.hAdd,``IZ.Term.add),(``HSub.hSub,``IZ.Term.sub),(``HMul.hMul,``IZ.Term.mul)] do
    if t.isAppOfArity op 6 then
      let a ← readTerm t.appFn!.appArg!
      let b ← readTerm t.appArg!
      return mkApp2 (mkConst con) a b
  if t.isAppOfArity ``Neg.neg 3 then
    return mkApp (mkConst ``IZ.Term.neg) (← readTerm t.appArg!)
  if t.isAppOfArity ``OfNat.ofNat 3 then
    return mkApp (mkConst ``IZ.Term.k) t
  let vars ← get
  let i := vars.idxOf t
  if i == vars.size then set (vars.push t)
  return mkApp (mkConst ``IZ.Term.x) (mkNatLit i)


elab "ipositivity" : tactic => withMainContext do
  let tgt := (← instantiateMVars (← getMainTarget)).consumeMData
  unless tgt.isAppOfArity ``LE.le 4 do throwError "expected an integer inequality"
  let (a,x) ← (readTerm tgt.appFn!.appArg!).run #[]
  let (b,x) ← (readTerm tgt.appArg!).run x
  let e ← mkListLit (mkConst ``Int) x.toList
  let p := mkApp3 (mkConst ``IZ.order) e a b
  let g ← getMainGoal
  replaceMainGoal (← g.apply p)

end IZ.Sign
