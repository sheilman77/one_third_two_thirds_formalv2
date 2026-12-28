module

public import NOTT.GateAdvance

@[expose] public section

set_option backward.isDefEq.respectTransparency false
/- Every omitted child is covered by the potential argument. A bad
   coordinate can be caused by the price as well as by the state. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

variable {s : State (Vertex d)} {t : Table}

def rest (v : Image) (y : Nat) := (v.atKey y).rest

def Concentrated (z : Vertex d) (s : State (Vertex d)) :=
  ∀ u : Vertex d, ¬sub z.val u.val → s.count u=0 ∧ s.cost u=0

theorem concentrated (g : OrderData d) (h : Charges) (z : Vertex d)
    (s : State (Vertex d)) (a : Bool) : Concentrated z (move g h z s a) := by
  intro u q
  have b := move_out g h z s a u.property q
  simp only [coords,OrderData.weights,OrderData.values,g.repack,Prod.mk.injEq] at b
  exact b

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p

theorem suffix {paid : Bool} (b : v.enough paid=true) :
    Suffix d h (fun y => (v.atKey y).budget paid) := by
  simp only [Image.enough,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,decide_eq_true_eq] at b
  constructor
  · rw [←p.endKey]
    exact b.1
  intro y n i t
  have e := b.2 _ (p.key n)
  rw [p.pred _ (p.key n)] at e
  exact e (prev y i,h.step (prev y i) i) (List.mem_map.mpr ⟨i,t,rfl⟩)

/-- A path from a to b pays the gap price at a, in addition to the
ordinary edge costs. At a clean source this pays the extra threshold.
At b the threshold is always at least the certified residual bound,
even when b lies outside the clean cone. -/
theorem potential (ok : v.validRest=true) (z : Vertex d)
    (clean : ∀ a, (g.net h).le z a → 0 ≤ (g.net h).price a) :
    (g.net h).Potential (fun y => rest v y.val) z := by
  simp only [Image.validRest,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq] at ok
  replace ok := ok.1
  obtain ⟨paid,b⟩ : ∃ paid : Bool, v.enough paid = true := by
    rcases ok.2 with b|b
    · exact ⟨true,b⟩
    · exact ⟨false,b⟩
  let C := fun y => (v.atKey y).budget paid
  have suf : Suffix d h C := p.suffix b
  refine ⟨?_,clean,?_⟩
  · change (v.atKey (top d)).rest = 0
    rw [←p.endKey]
    exact ok.1
  intro a _ m f
  have src : rest v a.val ≤ C a.val + h.price a.val := by
    have hp : 0 ≤ h.price a.val := clean a m
    cases paid <;> simp only [C,rest,Gate.Site.budget,Bool.cond_true,Bool.cond_false,
      p.gap _ (p.key a.property)] <;> omega
  have dst : C f.val ≤ rest v f.val := by
    cases paid <;> simp only [C,rest,Gate.Site.budget,Bool.cond_true,Bool.cond_false] <;> omega
  have n := g.nonneg h a.val f.property
  have i := Int.mul_le_mul_of_nonneg_left src n
  have j := Int.mul_le_mul_of_nonneg_right dst n
  have t := g.path_bound suf a.val f.property
  rw [Int.mul_add] at i
  change (if a.val=f.val then 0 else count d h a.val f.val)*rest v a.val ≤
    (if a.val=f.val then 0 else
      count d h a.val f.val*h.price a.val+cost d h a.val f.val) +
    rest v f.val*(if a.val=f.val then 0 else count d h a.val f.val)
  split
  · simp
  · omega

theorem still (w : Represents v t s) (z : Vertex d) (c : Concentrated z s)
    (u : v.still z.val t=true) :
    ∀ a : Vertex d, a≠(g.net h).last → s.count a=0 ∧ s.cost a=0 := by
  intro a e
  by_cases b : sub z.val a.val
  · have k := List.all_eq_true.mp u _ ((p.in_cone z.property).mpr ⟨a.property,b⟩)
    have q : a.val≠v.last := by
      rw [p.endKey]
      exact fun r => e (Subtype.ext r)
    simpa only [Bool.or_eq_true,beq_iff_eq,q,false_or,w a,Prod.mk.injEq] using k
  exact c a b

end Link
#print axioms Insertion.Rows.Graph.Link.potential
#print axioms Insertion.Rows.Graph.Link.suffix
end Insertion.Rows.Graph
