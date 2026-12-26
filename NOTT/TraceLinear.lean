import NOTT.TraceIndicators

/- Additive extension of local edge prices to arbitrary signed
   integer coefficients. No sign condition is used here. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {U H : α → Prop}

namespace Rate
variable {ι : Type}

def trivialCost (z : Int) : Rate α :=
  ⟨z,fun _ _ => 0,fun _ => 0,fun _ => 0⟩
def axpy (w : Int) (r s : Rate α) : Rate α :=
  ⟨w*r.root+s.root, fun K i => w*r.edge K i+s.edge K i,
    fun K => w*r.price K+s.price K, fun K => w*r.first K+s.first K⟩

theorem at_bonus (w : Int) (r s : Rate α) (E : List α) (H : α → Prop) :
    (axpy w r s).bonus E H=w*r.bonus E H+s.bonus E H := by
  by_cases h : E=[] <;> simp [bonus,axpy,h]

theorem at_score (w : Int) (r s : Rate α) (D : α → Prop) (p : List α) :
    (axpy w r s).score D p=w*r.score D p+s.score D p := by
  induction p with
  | nil => rfl
  | cons i p ih =>
    rw [score,score,score,ih,at_bonus]
    by_cases h : D i <;> simp only [if_pos,if_neg,h,axpy,if_true,if_false] <;> ipoly

theorem at_finish (w : Int) (r s : Rate α) (D : α → Prop) (p : List α) :
    (axpy w r s).finish D p=w*r.finish D p+s.finish D p := by
  rw [finish,finish,finish,at_score,at_bonus]
  ipoly

theorem trivial_finish (z : Int) (D : α → Prop) (p : List α) :
    (trivialCost z).finish D p=z := by
  have t : (trivialCost z).score D p=z := by
    induction p with
    | nil => rfl
    | cons i p ih => rw [score,ih];simp [trivialCost,bonus]
  rw [finish,t];simp [trivialCost,bonus]

def rates (r : ι → Rate α) (u : Certificate.Row ι) : List ι → Rate α
  | [] => trivialCost u.term
  | i::is => axpy (u.coeff i) (r i) (rates r u is)

theorem materialize (r : ι → Rate α) (u : Certificate.Row ι) (I : List ι) (X : ι → Int)
    (w : ∀ i ∈ I, (r i).finish D p=X i) : (rates r u I).finish D p=u.atPoint I X := by
  induction I with
  | nil => rw [rates,trivial_finish,Certificate.Row.atPoint,Finite.nil,Int.add_zero]
  | cons i is ih =>
    rw [rates,at_finish,ih (fun j e => w _ (by simp [e])),w _ (by simp)]
    simp only [Certificate.Row.atPoint,cons]
    omega

theorem vanishes (r : ι → Rate α) (u : Certificate.Row ι) (I : List ι)
    (h : ∀ i ∈ I, (r i).price D=0) : (rates r u I).price D=0 := by
  induction I with
  | nil => rfl
  | cons i is ih =>
    rw [rates]
    simp only [axpy,h i (by simp),ih (fun j e => h j (by simp [e])),Int.mul_zero,Int.zero_add]

#print axioms Insertion.Trace.Rate.materialize
end Rate
end
end Insertion.Trace
