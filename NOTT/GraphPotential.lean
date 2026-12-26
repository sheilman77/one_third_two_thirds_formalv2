import NOTT.GraphDifference
set_option backward.isDefEq.respectTransparency false

/- A local suffix bound is enough. In particular the bound itself
   may be negative. Only later gap prices on the active cone must
   be nonnegative when invoking the shortcut. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

structure Suffix (d : List Nat) (h : Charges) (C : Vec) : Prop where
  terminal : C (top d)=0
  edge : ∀ y∈ideals d, ∀ i∈incoming d y,
    C (prev y i)≤h.step (prev y i) i+C y

namespace OrderData
variable (g : OrderData d) {C : Vec}
include g

theorem path_bound (p : Suffix d h C) (x : Nat) (n : y∈ideals d) :
    count d h x y*C x ≤ cost d h x y + C y*count d h x y := by
  induction y using Nat.strongRecOn with
  | ind y ih =>
    have b : delta x y*C x=C y*delta x y := by
      by_cases e : x=y <;> simp [delta,e]
    rw [(g.recurse h x n).1,(g.recurse h x n).2,Int.add_mul,b,Int.mul_add,
      Int.add_left_comm,Int.mul_comm _ (C x),←scale,←scale,←plus]
    apply Int.add_le_add_left
    apply mono
    intro i l
    obtain ⟨u,w,_⟩ := g.edge y n i l
    have a := ih _ w u
    have k := Int.mul_le_mul_of_nonneg_right (p.edge y n i l) (g.nonneg h x u)
    rw [Int.add_mul] at k
    rw [Int.mul_comm (C x),Int.mul_comm _ (h.step _ _)]
    omega

theorem potential (p : Suffix d h C) {z : Vertex d}
    (b : ∀ y ∈ ideals d, sub z.val y → 0≤h.price y) :
    (g.net h).Potential (fun a => C a.val) z := by
  refine ⟨p.terminal,fun a v => b _ a.property v,?_⟩
  intro a _ v f
  have n := b _ a.property v
  have s := Int.mul_nonneg (g.nonneg h a.val f.property) n
  have t := g.path_bound p a.val f.property
  change (if a.val=f.val then 0 else count d h a.val f.val)*C a.val ≤
    (if a.val=f.val then 0 else
      count d h a.val f.val*h.price a.val+cost d h a.val f.val) +
    C f.val*(if a.val=f.val then 0 else count d h a.val f.val)
  split
  · simp
  · omega

theorem shortcut (p : Suffix d h C) {z : Vertex d}
    (b : ∀ y ∈ ideals d, sub z.val y → 0≤h.price y) (s : State (Vertex d))
    (q : ∀ y ∈ ideals d, sub z.val y →
      0≤g.weights s y ∧ 0≤g.values s y+C y*g.weights s y) : Witness (g.net h) z s := by
  refine Witness.price (g.potential p b) ?_
  intro y v
  have r := q _ y.property v
  simpa only [weights,values,g.repack] using r

end OrderData
#print axioms Insertion.Rows.Graph.OrderData.potential
#print axioms Insertion.Rows.Graph.OrderData.shortcut
end Insertion.Rows.Graph
