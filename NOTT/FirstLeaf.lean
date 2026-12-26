import NOTT.PilotCost

/- A complete terminal case from the manuscript. The implied order
   can have any finite exterior. No certificate or table hypotheses
   remain in the statement of the last theorem. -/
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

open Ranked Trace Ideals Classical
noncomputable section
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {D : α → Prop}

open Finite
variable {x y : Key R D}

variable (p : Profile R K L g) (len : 3 ≤ K) (h : Shape R D g)

include p len h

theorem allSlots (m : Model R A D) : SlotCheck m g := by
  intro x y n
  have e : code g x ≠ code g y := fun v => n (h.inject v)
  obtain ⟨_,c,s⟩ := checkedData _ _ e
  constructor
  · have a := regroup p len h m n (fun _ => 1)
    rw [const,const,Int.mul_one,Int.mul_one] at a
    exact a.trans c
  rw [regroup p len h m n,←s]
  apply equal
  intro q z
  have t := (slot p len h).mpr z
  exact charge_eq p len h m.roster x q (distinct t.well)
    (fun i v => ((t.mem _).mp v).2)

omit p len h in
theorem mode3 (w : Rank.Roster A) (s : Profile R A.length L g)
    (n : 3≤A.length) (q : Shape R D g) : False := by
  have d : Below R D := by rw [q.labels];exact rank_ideal s n
  let m := Trace.model s.hyp.strict w d
  exact close m s n q (allSlots s n q m)

omit p len h in
theorem firstLeaf (ks : KahnSaks) (o : Rank.Strict R) (w : Rank.Roster A)
    (ls : Rank.Enumerates R (↑A.length) L) (ne : L≠[]) (bias : Rank.Cumulative.Bias R L)
    (n : 3≤A.length) (cover : ∀ x, ∃ i, i<A.length ∧ g i=x)
    (sorted : ∀ i j, i<j → j<A.length → Rank.mean L (g i) < Rank.mean L (g j))
    (a : ∀ i, ¬R i (g 0)) (b : ∀ i, ¬R i (g 1)) (c : ∀ i, R i (g 2) ↔ i=g 1)
    (no_more : ∀ i, ¬initialSet g 3 i → ∃ j, R j i) : False :=
  mode3 w ⟨Rank.Cumulative.inputs ks o ls ne bias,by omega,cover,sorted⟩ n
    (D:=initialSet g 3) ⟨rfl,a,b,c,no_more⟩

#check Insertion.Pilot.firstLeaf
#print axioms Insertion.Pilot.allSlots
#print axioms Insertion.Pilot.firstLeaf
end
end Insertion.Pilot
