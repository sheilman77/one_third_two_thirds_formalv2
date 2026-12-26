module

public import NOTT.SlotTables
public import NOTT.Comparable

@[expose] public section

namespace Insertion.Tables
open Comparable
set_option autoImplicit false
set_option maxHeartbeats 3000000

theorem cmp_affine {k : Nat} (h : 1 ≤ k) (r : Comparable.Row) : Affine k r.f := by
  constructor
  · refine ⟨0,0,?_⟩
    intro z e
    unfold Row.f ordered
    rw [if_neg (by omega : ¬0 ≤ z),Int.zero_mul,Int.zero_add]
  · refine ⟨r.A,-r.B,?_⟩
    intro z e
    unfold Row.f ordered
    rw [if_pos (by omega : 0 ≤ z)]
    change r.A*(z+1-1)-r.B = r.A*z + -r.B
    rw [show z+1-1 = z by omega]
    omega

def cmpCheck (q : Input) (r : Comparable.Row) :=
  decide (q.fees = r.fees ∧ 1 ≤ q.k) && q.test r.f

theorem cmp_checked : comparable.all (fun q => rows.any (cmpCheck q)) = true := by
  decide +kernel

theorem all_comparable {q : Input} (h : q ∈ comparable) : OrderedValid q := by
  obtain ⟨r,hr,p⟩ := List.any_eq_true.mp (List.all_eq_true.mp cmp_checked q h)
  obtain ⟨v,t⟩ := Bool.and_eq_true_iff.mp p
  obtain ⟨a,b⟩ := of_decide_eq_true v
  intro m n s x y
  rw [a, faithful (cmp_affine b r) t]
  exact four hr m n s x y

#print axioms Insertion.Tables.all_comparable
end Insertion.Tables
