import NOTT.GateStart
set_option backward.isDefEq.respectTransparency false

/- The same executable update handles a whole step and its difference.
   In both cases the value propagated to a successor is the whole step. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

variable {s : State (Vertex d)} {t : Table}

def coords (g : OrderData d) (s : State (Vertex d)) (y : Nat) : Gate.Pair :=
  (g.weights s y,g.values s y)

noncomputable def move (g : OrderData d) (h : Charges) (z : Vertex d) (s : State (Vertex d)) (a : Bool) :=
  if a then (g.net h).step z s else (g.net h).diff z s

theorem Represents.atKey (w : Represents v t s) (g : OrderData d) (n : y ∈ ideals d) :
    v.get t y=coords g s y := by
  have e := w (g.encode y)
  rw [g.unpack n] at e
  exact e

theorem kept (g : OrderData d) (h : Charges) (z : Vertex d)
    (s : State (Vertex d)) (n : y∈ideals d) :
    coords g ((g.net h).keep z s) y=if sub z.val y then coords g s y else (0,0) := by
  have e : (g.net h).le z (g.encode y) ↔ sub z.val y := by
    change sub z.val (g.encode y).val ↔ _
    rw [g.unpack n]
  unfold coords OrderData.weights OrderData.values
  by_cases k : sub z.val y <;> simp [Net.keep,e,k]

theorem move_out (g : OrderData d) (h : Charges) (z : Vertex d) (s : State (Vertex d))
    (a : Bool) (n : y∈ideals d) (b : ¬sub z.val y) : coords g (move g h z s a) y=(0,0) := by
  obtain ⟨f,u⟩ := g.inactive h z s n b
  have e := kept g h z s n
  rw [if_neg b] at e
  obtain ⟨i,j⟩ := Prod.mk.inj e
  cases a
  · exact Prod.ext f u
  change (g.weights ((g.net h).keep z s) y+g.weights ((g.net h).diff z s) y,
    g.values ((g.net h).keep z s) y+g.values ((g.net h).diff z s) y)=(0,0)
  rw [i,j,f,u,Int.zero_add]

theorem include_eq (w : Represents v t s) (g : OrderData d) (h : Charges)
    (z : Vertex d) (a : Bool) (n : y∈ideals d) :
    Gate.includeOld v a z.val t y (coords g (move g h z s a) y)=
      coords g ((g.net h).step z s) y := by
  cases a
  · have e := kept g h z s n
    unfold Gate.includeOld
    simp only [Bool.false_or,Bool.not_eq_true',Bool.false_eq_true,if_false,move]
    by_cases k : sub z.val y
    · have l := (below _ _).mpr k
      rw [if_pos k] at e
      simp only [l,reduceCtorEq,if_false,w.atKey g n,←e]
      rfl
    have l : Gate.below z.val y=false := Bool.eq_false_iff.mpr (fun a => k ((below _ _).mp a))
    rw [if_neg k] at e
    simp only [l,if_true]
    obtain ⟨i,j⟩ := Prod.mk.inj e
    change _=(g.weights ((g.net h).keep z s) y+g.weights ((g.net h).diff z s) y,
      g.values ((g.net h).keep z s) y+g.values ((g.net h).diff z s) y)
    rw [i,j,Int.zero_add,Int.zero_add];rfl
  rfl

#print axioms Insertion.Rows.Graph.include_eq
end Insertion.Rows.Graph
