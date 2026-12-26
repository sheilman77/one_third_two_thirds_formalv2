module

public import NOTT.BlockConclusion
public import NOTT.TinyMass

@[expose] public section

namespace Insertion.Rank.Hyp
open One
set_option autoImplicit false
set_option maxHeartbeats 6000000

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {x y : α} (h : Hyp R N L)
include h

theorem wait28 (z : α) : 58*↑L.length ≤ 2*W R L z + 812*M R L z :=
  h.lower_wait z 28

theorem wait14 (z : α) (u : 2*W R L z ≤ 15*↑L.length) :
    (L.length:Int) ≤ 14*M R L z := by
  have v := h.lower_wait z 14
  change 30*↑L.length ≤ 2*W R L z+210*M R L z at v
  omega

theorem incident (a : mean L x < mean L y)
    (d : 100*(mean L y-mean L x) ≤ 249*↑L.length) :
    ↑L.length < 28*M R L x ∧ ↑L.length < 28*M R L y := by
  have s := h.size
  by_cases f : R x y
  · have v := h.cmp f
    have c := h.wait28 x
    have j := h.wait28 y
    omega
  obtain ⟨ne,ji,b⟩ := h.orientation a
  have ls : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
  have w := Law.cap_at (x:=x) (y:=y) h.strict ls ne
  have t := h.setup ne f ji b
  have g : 28*min (M R L x) (M R L y) ≤ ↑L.length → False := by
    intro u
    rw [←Pair.S_eq L x y] at u
    have e := Tiny.resolve t (Pair.distance_two h.strict h.lists ne f ji) w u
    rw [Pair.S_eq,Pair.D_eq] at e
    unfold mean at d
    omega
  have a1 := Int.min_le_left (M R L x) (M R L y)
  have a2 := Int.min_le_right (M R L x) (M R L y)
  exact ⟨Int.lt_of_not_ge (fun c => g (by omega)), Int.lt_of_not_ge (fun c => g (by omega))⟩

#print axioms Insertion.Rank.Hyp.incident
end Insertion.Rank.Hyp
