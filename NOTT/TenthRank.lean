import NOTT.ExactShape
set_option backward.isDefEq.respectTransparency false

/- Even when 2 and 5 are both predecessors one can use
   max(f_2,f_5) ≤ f_5 + f_2 + f_1 - 1 in zero-based ranks.
   This gives 7.03016 in one-based ranks, sufficient for the test. -/
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

namespace Scene
variable {s : Scene d r}


namespace Delayed
variable (p : s.Delayed j)
include p

theorem tenth_rank (e : ExactNine d) (u : ¬s.R (s.g 3) (s.g 9)) :
    1000000*s.last 9≤7030160*s.N := by
  have t := p.size
  have q := s.plenty
  have z : s.digitAt 4=wing 2 := (s.letter (by omega)).symm.trans e.right
  have g := s.wing_pred z
  have b : ∀ a, s.R a (s.g 9) → a=s.g 1 ∨ a=s.g 4 ∨ s.R a (s.g 4) := by
    intro a v
    obtain ⟨k,w,rfl⟩ := s.prof.cover a
    have r := Tree.increasing s.prof w v
    by_cases h : 5≤k
    · have l : s.R (s.g 3) (s.g k) := by
        exact s.named_edge (by omega) (e.base _ h r)
      exact False.elim (u (s.world.strict.trans l v))
    rcases (show k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 by omega) with rfl|rfl|rfl|rfl|rfl
    · exact Or.inr (Or.inr ((g _).mpr (Or.inl rfl)))
    · exact Or.inl rfl
    · exact Or.inr (Or.inr ((g _).mpr (Or.inr rfl)))
    · exact False.elim (u v)
    exact Or.inr (Or.inl rfl)
  have y : s.last 9≤s.H 4+s.H 1+s.H 0-3*s.N := by
    rw [s.as_bottom]
    have w : s.H 4+s.H 1+s.H 0-3*s.N=tally s.L (fun f => f (s.g 4)+f (s.g 1)+f (s.g 0)) := by
      rw [plus,plus];unfold Scene.H mean;omega
    rw [w]
    apply Finite.mono
    intro f h
    have l := (s.world.lists.exactList _).mp h
    have f1 := l.bound (s.g 0)
    have f2 := l.bound (s.g 1)
    have f5 := l.respects ((g _).mpr (Or.inl rfl))
    have n : f (s.g 0)≠f (s.g 1) := fun a => (s.triad p.mode).ab (l.unique a)
    rcases (s.lower 9 h).hit with a|⟨x,r,a⟩
    · omega
    rcases b x r with rfl|rfl|w
    · omega
    · omega
    have : f x<f (s.g 4) := l.respects w;omega
  have l : 1000000*s.H 4≤6360000*s.N := s.rank_ub (by omega)
  have a := (s.three p.mode).one
  have m := (s.three p.mode).means.1
  omega

#print axioms Insertion.Rows.Scene.Delayed.tenth_rank
end Delayed
end Scene
end
end Insertion.Rows
