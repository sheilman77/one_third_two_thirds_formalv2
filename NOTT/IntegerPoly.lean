import Lean

/- A small equality tactic for polynomials over Int. A reflected polynomial
   is evaluated formally. Its list of terms is accumulated by coefficient,
   and the kernel reduces the resulting closed equality to reflexivity.
   No tactic or decision procedure is assumed correct as an axiom. -/
namespace IZ
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 16000

inductive Term where
 | k (i : Int)
 | x (i : Nat)
 | add (a b : Term)
 | sub (a b : Term)
 | mul (a b : Term)
 | neg (a : Term)

abbrev Env := List Int
abbrev Key := List Nat
abbrev Poly := List (Key × Int)

def val (e : Env) : Term → Int
 | .k i => i
 | .x i => e[i]?.getD 0
 | .add a b => val e a + val e b
 | .sub a b => val e a - val e b
 | .mul a b => val e a * val e b
 | .neg a => -val e a

def mon (e : Env) : Key → Int
 | [] => 1
 | i::is => e[i]?.getD 0 * mon e is

def run (e : Env) : Poly → Int
 | [] => 0
 | (k,v)::ps => v * mon e k + run e ps

def adjoin (i : Nat) : Key → Key
 | [] => [i]
 | j::js => if i ≤ j then i::j::js else j::adjoin i js

def combine : Key → Key → Key
 | [], k => k
 | i::is,k => adjoin i (combine is k)

def push (k : Key) (v : Int) : Poly → Poly
 | [] => if v == 0 then [] else [(k,v)]
 | (l,w)::ps => if k == l then
     if v+w == 0 then ps else (l,v+w)::ps
   else (l,w)::push k v ps

def collect (p : Poly) : Poly → Poly
 | [] => p
 | (k,v)::ps => push k v (collect p ps)

def times (k : Key) (v : Int) : Poly → Poly
 | [] => []
 | (l,w)::ps => (combine k l,v*w)::times k v ps

def prod (p : Poly) : Poly → Poly
 | [] => []
 | (k,v)::ps => collect (prod p ps) (times k v p)

def nf : Term → Poly
 | .k v => [([],v)]
 | .x i => [([i],1)]
 | .add a b => collect (nf a) (nf b)
 | .sub a b => collect (nf a) (times [] (-1) (nf b))
 | .mul a b => prod (nf a) (nf b)
 | .neg a => times [] (-1) (nf a)

variable (e : Env)

theorem mon_adjoin (i : Nat) (k : Key) :
    mon e (adjoin i k) = e[i]?.getD 0 * mon e k := by
  induction k with
  | nil => rfl
  | cons j js ih =>
    rw [adjoin]
    split
    · rfl
    · rw [mon,ih,mon, Int.mul_left_comm]

theorem mon_combine (k l : Key) :
    mon e (combine k l) = mon e k * mon e l := by
  induction k with
  | nil => simp [mon, combine]
  | cons i is ih => rw [combine,mon_adjoin,ih,mon,Int.mul_assoc]

theorem run_push (k : Key) (v : Int) (p : Poly) :
    run e (push k v p) = v * mon e k + run e p := by
  induction p with
  | nil =>
    rw [push]
    split
    · rename_i h
      simp [eq_of_beq h,run]
    · rfl
  | cons a p ih =>
    obtain ⟨l,w⟩ := a
    rw [push, run]
    split
    · rename_i h
      have t := eq_of_beq h
      subst l
      split
      · rename_i b
        have q : v+w=0 := eq_of_beq b
        have m := congrArg (fun x => x * mon e k) q
        simp only [Int.add_mul,Int.zero_mul] at m
        omega
      · rw [run,Int.add_mul]
        omega
    · rw [run,ih]
      omega

theorem run_collect (p q : Poly) : run e (collect p q) = run e p + run e q := by
  induction q with
  | nil => simp [run,collect]
  | cons a p ih =>
    obtain ⟨k,v⟩ := a
    rw [collect,run_push,ih,run]
    omega

theorem run_times (k : Key) (v : Int) (p : Poly) :
    run e (times k v p) = v * mon e k * run e p := by
  induction p with
  | nil => simp [times, run]
  | cons a p ih =>
    obtain ⟨l,w⟩ := a
    rw [times,run,ih,mon_combine,run]
    simp only [Int.mul_add,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]

theorem run_prod (p q : Poly) : run e (prod p q) = run e p * run e q := by
  induction q with
  | nil => simp [prod,run]
  | cons a q ih =>
    obtain ⟨k,v⟩ := a
    rw [prod,run_collect,ih,run_times,run]
    simp only [Int.mul_add,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm,Int.add_comm]

theorem correct (t : Term) : run e (nf t) = val e t := by
  induction t <;>
    simp_all only [nf,val,run_collect,run_times,run_prod,mon,run,Int.one_mul,Int.mul_one,
      Int.neg_mul,Int.add_zero,Int.sub_eq_add_neg]

theorem sound (a b : Term) (h : collect [] (nf (.sub a b)) = []) :
    val e a = val e b := by
  have t := congrArg (run e) h
  rw [run_collect,correct,val] at t
  simp only [run] at t
  omega

end IZ

namespace IZ.Tactic
open Lean Meta Elab Tactic

private partial def reify (t : Expr) : StateT (Array Expr) MetaM Expr := do
  let t := t.consumeMData
  for (op,con) in [(``HAdd.hAdd,``IZ.Term.add),(``HSub.hSub,``IZ.Term.sub),(``HMul.hMul,``IZ.Term.mul)] do
    if t.isAppOfArity op 6 then
      let a ← reify t.appFn!.appArg!
      let b ← reify t.appArg!
      return mkApp2 (mkConst con) a b
  if t.isAppOfArity ``Neg.neg 3 then
    return mkApp (mkConst ``IZ.Term.neg) (← reify t.appArg!)
  if t.isAppOfArity ``OfNat.ofNat 3 then
    return mkApp (mkConst ``IZ.Term.k) t
  let vars ← get
  let i := vars.idxOf t
  if i == vars.size then set (vars.push t)
  return mkApp (mkConst ``IZ.Term.x) (mkNatLit i)

/-- Close a polynomial identity over Int by a proved normalization. -/
elab "ipoly" : tactic => withMainContext do
  let tgt ← whnf (← instantiateMVars (← getMainTarget))
  let some (ty,l,r) := tgt.eq? | throwError "ipoly expects an equality"
  unless ← isDefEq ty (mkConst ``Int) do throwError "ipoly expects Int"
  let (a,x) ← (reify l).run #[]
  let (b,x) ← (reify r).run x
  let e ← mkListLit (mkConst ``Int) x.toList
  let nil ← mkListLit (← mkAppM ``Prod #[← mkAppM ``List #[mkConst ``Nat],mkConst ``Int]) []
  let proof := mkApp4 (mkConst ``IZ.sound) e a b (← mkEqRefl nil)
  unless ← isTypeCorrect proof do throwError "polynomial identity check failed"
  unless ← isDefEq (← inferType proof) tgt do throwError "reification mismatch"
  let g ← getMainGoal
  g.assign proof
  replaceMainGoal []

end IZ.Tactic
