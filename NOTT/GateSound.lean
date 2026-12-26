import NOTT.GatePrune
set_option backward.isDefEq.respectTransparency false

/- A successful fold visited each required child. The cursor is free
   to suggest either branch. Exhausted fuel can never prove a sign. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table Cursor Choice)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

variable {s : State (Vertex d)} {t : Table} {a b : Cursor}

theorem hit {f : Cursor → Nat → Option Cursor} {xs : List Nat}
    (ok : xs.foldlM f a = some b) (u : y ∈ xs) :
    ∃ i j, f i y = some j := by
  induction xs generalizing a with
  | nil => contradiction
  | cons x xs ih =>
    rw [List.foldlM_cons] at ok
    cases e : f a x with
    | none => simp [e] at ok
    | some c =>
      rcases List.mem_cons.mp u with rfl|m
      · exact ⟨a,c,e⟩
      exact ih (a:=c) (by simpa [e] using ok) m

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p

theorem sign (w : Represents v t s) (q : 0 ≤ (v.get t v.last).2) :
    0 ≤ s.cost (g.net h).last := by
  have e := w (g.net h).last
  rw [p.endKey] at q
  change v.get t (top d) = _ at e
  rwa [e] at q

theorem sound (last : h.price (top d)=0) (suf : v.validRest=true)
    (z : Vertex d) (w : Represents v t s) (c : Concentrated z s)
    (ok : v.test k z.val t a = some b) :
    Witness (g.net h) z s := by
  induction k generalizing z t s a b with
  | zero => simp [Image.test] at ok
  | succ k ih =>
    rw [Image.test] at ok
    split at ok
    · contradiction
    rename_i n
    have base := p.sign g w (Int.not_lt.mp n)
    split at ok
    · rename_i j
      exact empty_steps (g.graded last).1 base (p.still g w z c j)
    apply decide_child (C:=fun u => rest v u.val) base
    · intro j q
      exact g.potential (p.suffix suf) (fun y m e => q ⟨y,m⟩ e)
    intro u l f dirty
    obtain ⟨i,j,step⟩ := hit ok (p.children g w z u l f dirty)
    unfold Image.visit at step
    have cert := ih u (p.advance g w u i.next.1)
      (concentrated g h u s i.next.1) step
    unfold move at cert
    split at cert
    · exact Or.inr cert
    exact Or.inl cert

end Link
#print axioms Insertion.Rows.Graph.Link.sound
end Insertion.Rows.Graph
