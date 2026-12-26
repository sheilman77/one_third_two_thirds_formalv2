import NOTT.GateAdvance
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

theorem suffix (b : v.validRest=true) : Suffix d h (rest v) := by
  simp only [Image.validRest,Bool.and_eq_true,beq_iff_eq,List.all_eq_true,decide_eq_true_eq] at b
  constructor
  · unfold rest
    rw [←p.endKey]
    exact b.1
  intro y n i t
  have e := b.2 _ (p.key n)
  rw [p.pred _ (p.key n)] at e
  exact e (prev y i,h.step (prev y i) i) (List.mem_map.mpr ⟨i,t,rfl⟩)

theorem children (w : Represents v t s) (z u : Vertex d)
    (b : (g.net h).le z u) (f : u≠(g.net h).last)
    (a : ¬Clean (g.net h) (fun y => rest v y.val) u s) :
    u.val∈v.kids z.val t := by
  let ys := (v.cone z.val).filter (v.bad t)
  have e : ∃ x∈ys, Gate.below u.val x=true := by
    apply Classical.byContradiction
    intro l
    apply a
    intro x m
    have k : v.bad t x.val ≠ true := by
      intro j
      have o : x.val∈v.cone z.val :=
        (p.in_cone z.property).mpr ⟨x.property,(g.net h).trans b m⟩
      exact l ⟨x.val,List.mem_filter.mpr ⟨o,j⟩,(below ..).mpr m⟩
    simp only [ne_eq,Image.bad,Bool.or_eq_true,decide_eq_true_eq,w x,
      p.gap _ (p.key x.property),not_or,Int.not_lt] at k
    exact ⟨k.1.1,k.1.2,k.2⟩
  obtain ⟨x,l,m⟩ := e
  have k : ys.isEmpty≠true := by
    intro j
    rw [List.isEmpty_iff.mp j] at l
    contradiction
  have q : u.val≠v.last := by
    rw [p.endKey]
    exact fun r => f (Subtype.ext r)
  unfold Image.kids
  rw [if_neg k]
  exact List.mem_filter.mpr ⟨(p.in_cone z.property).mpr ⟨u.property,b⟩,
    by simp only [Bool.and_eq_true]; exact ⟨by simp [q],List.any_eq_true.mpr ⟨x,l,m⟩⟩⟩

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
#print axioms Insertion.Rows.Graph.Link.children
#print axioms Insertion.Rows.Graph.Link.suffix
end Insertion.Rows.Graph
