import NOTT.TraceLinear
import NOTT.InitialRun

/- Precisely the four nonconstant families in the certificate.
   Ranks have been translated to the paper's one-based convention.
   A name on a reversal is listed in the order tested. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

inductive Feature (α : Type)
  | rank (i : α)
  | last (i : α)
  | earlier (i j : α)
  | initial (K : α → Prop)

namespace Feature
def legal (D : α → Prop) : Feature α → Prop
  | .rank i | .last i => D i
  | .earlier i j => D i ∧ D j ∧ i≠j
  | .initial _ => True

def value (R : α → α → Prop) (D : α → Prop) (f : α → Int) : Feature α → Int
  | .rank i => f i+1
  | .last i => Rank.bottom R f i
  | .earlier i j => if f i < f j then 1 else 0
  | .initial H => if H=Ideals.initialRun D f then 1 else 0

def cost (R : α → α → Prop) (A : List α) : Feature α → Rate α
  | .rank i => time A (fun j => j=i)
  | .last i => time A (fun j => R j i)
  | .earlier i j => precedes i j
  | .initial H => event H

theorem nonneg {f : α → Int} {N : Int} (d : Listing R N f) (D : α → Prop) (i : Feature α) :
    0 ≤ value R D f i := by
  cases i with
  | rank j => rw [value];have := d.bound j;omega
  | last j =>
    obtain ⟨z,h⟩ := lower_exists (ι:=id) (R:=R) d j
    rw [value,h.eq];exact h.floor
  | earlier i j => rw [value];split <;> decide
  | initial H => rw [value];split <;> decide

theorem pays (w : Roster A) (d : Below R D) (t : All R p) (i : Feature α)
    (h : legal D i) : (cost R A i).finish D p=value R D (pos p) i := by
  cases i with
  | rank j => exact rank_pay w t h
  | last j => exact last_pay w d t h
  | earlier j k =>
    rw [legal] at h
    exact order_pay h.1 h.2.1 h.2.2 t
  | initial H =>
    have e : run D p=Ideals.initialRun D (pos p) := by
      funext j;simp [run,seen,Ideals.initialRun,t.2]
    rw [cost,value,event_pay _ _ t,e]

theorem full_zero (A : List α) (d : Below R D) (i : Feature α) (h : legal D i) :
    (cost R A i).price D=0 := by
  cases i with
  | rank j =>
    have v : Ideals.Sub (fun i => i=j) D := by rintro i rfl;exact h
    exact if_pos v
  | last j =>
    have v : Ideals.Sub (fun i => R i j) D := fun _ e => d _ _ h e
    exact if_pos v
  | earlier => rfl
  | initial => rfl

end Feature

namespace Model
open Certificate
variable (m : Model R A D)
variable {L : List (α → Int)} {I : List (Feature α)} {ρ : Type}

def bill {R : α → α → Prop} {A : List α} (I : List (Feature α)) (z : Row (Feature α)) :=
  Rate.rates (Feature.cost R A) z I

theorem bill_graded (h : ∀ i ∈ I, Feature.legal D i) (z : Row (Feature α)) :
    (m.net (bill (R:=R) (A:=A) I z)).Graded :=
  m.graded _ (Rate.vanishes _ z I (fun i e => Feature.full_zero A m.ideal _ (h i e)))

def Pass (Q : Key R D → Prop) (r : Rate α) :=
  0 ≤ (withFirst r [] (m.state r [])).cost (full m.ideal) ∧
  ∀ g, Q g → (m.net r).Safe g (m.first r g)

/-- Complete implication from exact row bounds and the transfer
    checks to rejection of the poset. Every used row needs a proof.
    Each instance must separately establish Pass. -/
theorem refute (ls : Enumerates R (↑A.length) L) (ne : L ≠ [])
    (h : ∀ i ∈ I, Feature.legal D i) (Q : Key R D → Prop) (u : m.Permits Q)
    (rs : List ρ) (w : ρ → Int) (rows : ρ → Row (Feature α)) (allow : ρ → Int)
    {d slack : Int} (hd : 0 < d) (hs : 0 < slack)
    (nw : ∀ r ∈ rs, 0 ≤ w r) (nz : ∃ r ∈ rs, 0 < w r)
    (bounds : ∀ r ∈ rs, 0 < w r →
      tally L (fun x => (rows r).atPoint I (Feature.value R D x)) ≤ ↑L.length*allow r)
    (checked : m.Pass Q (bill (R:=R) (A:=A) I
      (floorRow d (Certificate.combine rs w rows allow slack)))) : False := by
  apply Certificate.criterion ls.unique ne I (Feature.value R D)
    (fun x hx i _ => Feature.nonneg ((ls.exactList _).mp hx) D i)
    rs w rows allow hd hs nw nz bounds (projection R D)
  let z := floorRow d (Certificate.combine rs w rows allow slack)
  refine m.fibers ls (bill (R:=R) (A:=A) I z) _ ?_ Q u checked.2 checked.1
  intro p v
  exact (Rate.materialize (Feature.cost R A) z I _ (fun i e =>
    Feature.pays m.roster m.ideal v i (h _ e))).symm

#print axioms Insertion.Trace.Feature.pays
#print axioms Insertion.Trace.Model.bill_graded
#print axioms Insertion.Trace.Model.refute
end Model
end
end Insertion.Trace
