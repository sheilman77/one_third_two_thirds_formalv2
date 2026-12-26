import NOTT.LatticeCount
import NOTT.PrefixSplit
set_option backward.isDefEq.respectTransparency false

/- Split a listing at x, with y strictly later. An extra set D can be
   required before x. The two sides vary in opposite directions. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
def after (x : α) (U : α → Prop) := drop (rest U) x

structure Cut (R : α → α → Prop) (x y : α) (D U : α → Prop) : Prop where
  ideal : Below R U
  pivot : ¬ U x
  ready : ∀ i, R i x → U i
  later : ¬ U y
  extra : Ideals.Sub D U

variable {D : α → Prop}
namespace Cut

theorem lower (u : Cut R x y D U) (v : Cut R x y D V) : Cut R x y D (meet U V) :=
  ⟨down_meet u.ideal v.ideal,fun a => u.pivot a.1,fun i h => ⟨u.ready i h,v.ready i h⟩,
    fun a => u.later a.1,fun i h => ⟨u.extra i h,v.extra i h⟩⟩

theorem upper (u : Cut R x y D U) (v : Cut R x y D V) : Cut R x y D (join U V) :=
  ⟨down_join u.ideal v.ideal,fun a => a.elim u.pivot v.pivot,fun i h => Or.inl (u.ready i h),
    fun a => a.elim u.later v.later,fun i h => Or.inl (u.extra i h)⟩

theorem residual (u : Cut R x y D U) : Below (rev R) (after x U) := by
  have t : Peak (rev R) (rest U) x := ⟨u.pivot,fun a n p => n (u.ready a p)⟩
  exact below_drop (rest_below u.ideal) t

theorem has (u : Cut R x y D U) (n : x≠y) : after x U y :=
  ⟨u.later,Ne.symm n⟩

theorem available (u : Cut R x y (preds R y) U) (n : x≠y) :
    Available R (after x U) y := ⟨u.has n,fun _ v t => v.1 (u.extra _ t)⟩

theorem plain (u : Cut R x y D U) : Cut R x y empty U :=
  ⟨u.ideal,u.pivot,u.ready,u.later,fun _ h => False.elim h⟩

theorem require (u : Cut R x y empty U) (p : Ideals.Sub D U) : Cut R x y D U :=
  ⟨u.ideal,u.pivot,u.ready,u.later,p⟩
end Cut

theorem flip_lower (x : α) (U V : α → Prop) :
    after x (meet U V)=join (after x U) (after x V) := by
  funext i;apply propext
  by_cases e : U i <;> by_cases f : V i <;> simp [after,drop,rest,meet,join,e,f]

theorem flip_upper (x : α) (U V : α → Prop) :
    after x (join U V)=meet (after x U) (after x V) := by
  funext i;apply propext
  by_cases e : U i <;> by_cases f : V i <;> simp [after,drop,rest,meet,join,e,f]

abbrev Weight (α : Type) := (α → Prop) → Int

def mass (R : α → α → Prop) (x y : α) (D : α → Prop) (E F : Weight α) (U : α → Prop) :=
  if Cut R x y D U then E U * F (after x U) else 0

def sum (A : List α) (R : α → α → Prop) (x y : α) (D : α → Prop) (E F : Weight α) :=
  tally (sets A) (mass R x y D E F)

variable {E F G T : Weight α}
theorem nn
    (q : ∀ U, Cut R x y D U → 0≤T U)
    (r : ∀ U, Cut R x y D U → 0≤G (after x U)) (U : α → Prop) :
    0≤mass R x y D T G U := by
  unfold mass;split
  · rename_i a
    exact Int.mul_nonneg (q _ a) (r _ a)
  omega

#print axioms Insertion.Cuts.Cut.residual
end
end Insertion.Cuts
