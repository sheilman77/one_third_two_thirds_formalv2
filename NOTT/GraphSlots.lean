import NOTT.GraphPaths
set_option backward.isDefEq.respectTransparency false
/- The unrestricted incoming-edge recursion agrees with the slot table:
   edges that remove an element of the source carry no paths from it. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

theorem filtered (d : List Nat) (y : Nat) (f : Nat → Int) :
    tally (incoming d y) f=tally (digits d.length y) (fun i =>
      if free d 0 y i then f i else 0) := by
  unfold incoming
  generalize digits d.length y = l
  induction l with
  | nil => rfl
  | cons i l ih =>
    by_cases a : free d 0 y i
    · simp [List.filter_cons,a,cons,ih]
    simp [List.filter_cons,a,cons,ih]

namespace OrderData
variable (g : OrderData d)
include g

theorem same_sum (x : Nat) (n : y∈ideals d) (f : Nat → Nat → Int)
    (a : ∀ z ∈ ideals d, ¬sub x z → ∀ i, f z i=0) :
    tally (incoming d y) (fun i => f (prev y i) i)=backSum d x y f := by
  rw [filtered,←back_eq]
  apply equal
  intro i m
  by_cases b : free d x y i
  · have c : free d 0 y i := ⟨by simp,b.2⟩
    simp [fastBack,b,c,prev]
  by_cases c : free d 0 y i
  · have k : i∈incoming d y := List.mem_filter.mpr ⟨m,decide_eq_true c⟩
    obtain ⟨v,_,_,_,p⟩ := g.edge y n i k
    have t : ¬sub x (prev y i) := fun s =>
      b ⟨fun z => p (contained.mp s i z),c.2⟩
    rw [if_pos c,if_neg b,a _ v t]
  rw [if_neg c,if_neg b]

theorem slots (h : Charges) : SlotTable d h (count d h) (cost d h) := by
  refine ⟨fun _ n => g.diag h n,?_⟩
  intro x _ y n a
  rw [(g.recurse h x n).1,(g.recurse h x n).2,delta,if_neg a,Int.zero_add]
  constructor
  · apply g.same_sum x n (fun z _ => count d h x z)
    exact fun _ m u _ => (g.absent h m u).1
  apply g.same_sum x n (fun z i => cost d h x z+count d h x z*h.step z i)
  intro z m u i
  obtain ⟨e,f⟩ := g.absent h m u
  rw [e,f,Int.zero_mul,Int.add_zero]

end OrderData
#print axioms Insertion.Rows.Graph.OrderData.slots
end Insertion.Rows.Graph
