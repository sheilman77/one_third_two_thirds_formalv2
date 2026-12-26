import NOTT.GraphOrder
set_option backward.isDefEq.respectTransparency false
/- Path counts and sums are defined by incoming edges. Unreachable
   entries vanish. The diagonal contributes just the empty path. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges}

def delta (x y : Nat) : Int := if x=y then 1 else 0

def paths (d : List Nat) (h : Charges) (x y : Nat) : Int × Int :=
  let p := fun i => if _e : prev y i < y then paths d h x (prev y i) else (0,0)
  (delta x y+tally (incoming d y) (fun i => (p i).1),
   tally (incoming d y) (fun i => (p i).2+(p i).1*h.step (prev y i) i))
termination_by y

def count (d : List Nat) (h : Charges) (x y : Nat) := (paths d h x y).1
def cost (d : List Nat) (h : Charges) (x y : Nat) := (paths d h x y).2

namespace OrderData
variable (g : OrderData d)
include g
theorem recurse (h : Charges) (x : Nat) (n : y ∈ ideals d) :
    count d h x y=delta x y+tally (incoming d y) (fun i => count d h x (prev y i)) ∧
    cost d h x y=tally (incoming d y) (fun i =>
      cost d h x (prev y i)+count d h x (prev y i)*h.step (prev y i) i) := by
  unfold count cost
  rw [paths]
  simp only
  constructor
  · congr 1
    apply equal
    intro i b
    rw [dif_pos (g.edge y n i b).2.1]
  apply equal
  intro i b
  rw [dif_pos (g.edge y n i b).2.1]

theorem nonneg (h : Charges) (x : Nat) (n : y ∈ ideals d) : 0≤count d h x y := by
  induction y using Nat.strongRecOn with
  | ind y ih =>
    rw [(g.recurse h x n).1]
    apply Int.add_nonneg
    · unfold delta; split <;> decide
    apply positive
    intro i b
    exact ih _ (g.edge y n i b).2.1 (g.edge y n i b).1

theorem absent (h : Charges) (n : y∈ideals d) (p : ¬sub x y) :
    count d h x y=0 ∧ cost d h x y=0 := by
  induction y using Nat.strongRecOn with
  | ind y ih =>
    have a : x≠y := fun e => p (e ▸ refl x)
    have b : ∀ i∈incoming d y, count d h x (prev y i)=0 ∧ cost d h x (prev y i)=0 := by
      intro i l
      obtain ⟨m,q,w,_⟩ := g.edge y n i l
      exact ih _ q m (fun c => p (trans c w))
    rw [(g.recurse h x n).1,(g.recurse h x n).2,delta,if_neg a,Int.zero_add]
    constructor
    · exact (equal (fun i t => (b i t).1)).trans (zero _)
    refine Eq.trans ?_ (zero (incoming d y))
    apply equal
    intro i t
    rw [(b i t).1,(b i t).2,Int.zero_mul,Int.add_zero]

theorem diag (h : Charges) (n : y∈ideals d) :
    count d h y y=1 ∧ cost d h y y=0 := by
  have b : ∀ i∈incoming d y, count d h y (prev y i)=0 ∧ cost d h y (prev y i)=0 := by
    intro i l
    obtain ⟨m,q,w,_⟩ := g.edge y n i l
    exact g.absent h m (fun p => Nat.ne_of_lt q (antisymm w p))
  rw [(g.recurse h y n).1,(g.recurse h y n).2,delta,if_pos rfl]
  constructor
  · rw [equal (fun i t => (b i t).1),zero,Int.add_zero]
  refine Eq.trans ?_ (zero (incoming d y))
  apply equal
  intro i t
  rw [(b i t).1,(b i t).2,Int.zero_mul,Int.add_zero]

end OrderData
#print axioms Insertion.Rows.Graph.OrderData.diag
end Insertion.Rows.Graph
