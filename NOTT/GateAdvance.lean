import NOTT.GateStep
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

variable {s : State (Vertex d)} {t : Table}

namespace Link
variable (p : Link d r h v) (g : OrderData d)
include p

theorem adjust (w : Represents v t s) (z : Vertex d) (a : Bool)
    (n : y∈ideals d) (b : sub z.val y) (u : Table)
    (e : ∀ j∈ideals d, j<y → v.get u j=coords g (move g h z s a) j) :
    v.adjust a z.val t y u=coords g (move g h z s a) y := by
  let N := g.net h
  let f := fun j => Gate.includeOld v a z.val t j (v.get u j)
  let x := N.step z s
  have c : ∀ i∈incoming d y, f (prev y i)=coords g x (prev y i) := by
    intro i l
    obtain ⟨m,k,_⟩ := g.edge y n i l
    unfold f
    rw [e _ m k]
    exact include_eq w g h z a m
  have q := kept g h z s n
  rw [if_pos b] at q
  unfold Image.adjust
  rw [p.gather (f:=f) n (g.weights x) (g.values x) c,
    p.gap _ (p.key n),w.atKey g n,←q]
  cases a
  · have l := g.diff_rule h z s
    simp only [Gate.seed,Bool.false_eq_true,if_false,Int.zero_add]
    exact Prod.ext (l.ways _ n).symm (l.pay _ n).symm
  have l := g.fill_step h z s
  exact Prod.ext (l.ways _ n).symm (l.pay _ n).symm

theorem advance (w : Represents v t s) (z : Vertex d) (a : Bool) :
    Represents v (v.advance a z.val t) (move g h z s a) := by
  intro y
  have u := p.solve (fn:=v.adjust a z.val t) (T:=coords g (move g h z s a)) z.property
    (fun _ n b => move_out g h z s a n b) (fun _ => p.adjust g w z a) y.property
  simpa only [Image.advance,coords,OrderData.weights,OrderData.values,g.repack] using u

end Link
#print axioms Insertion.Rows.Graph.Link.advance
end Insertion.Rows.Graph
