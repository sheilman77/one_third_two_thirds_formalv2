import NOTT.CutTimes
import NOTT.TwoExits
set_option backward.isDefEq.respectTransparency false

/- Charge one unit of time now, and use the time bound again only
   on paths missing the first opportunity to stop. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

variable {E T : (α → Prop) → Int} {D : α → Prop}
namespace Stop
variable (c : Stop R A D E T)
include c

theorem first_estimate (d : Below R H) (p : Peak R H a) (k : D a) :
    E H ≤ T H ∧ E (drop H a)*T H≤E H*E H := by
  have l := c.recurs d
  have n := Finite.positive (xs:=A) (fun t _ => c.time_step d t)
  have u : E H*tally A (draw R T D H) + T H*E (drop H a) ≤
      T H*tally A (Ideals.part E R H) := by
    have z : T H*E (drop H a)=tally A (fun t => if t=a then T H*E (drop H a) else 0) := by
      rw [pick c.roster.unique,if_pos (c.roster.covers a)]
    rw [z,←scale,←scale,←plus]
    apply Finite.mono
    intro t _
    by_cases e : t=a
    · subst t
      rw [if_pos rfl,active p,draw,if_neg (fun q => q.2 k),Int.mul_zero,Int.zero_add]
      exact Int.le_refl _
    rw [if_neg e,Int.add_zero,draw]
    split
    · rename_i f
      rw [active f.1,Int.mul_comm (T H)]
      exact c.deletion d t f.1 f.2
    rw [Int.mul_zero]
    exact Int.mul_nonneg (c.nnTime d) (c.toCounter.nn d _)
  rw [c.last d ⟨a,p.1⟩,Int.mul_comm (T H),Int.mul_comm (T H),
    show tally A (draw R T D H)=T H-E H by omega,Int.mul_sub] at u
  omega

omit c in
theorem first_algebra {n u t h m : Int} (a : 0<n) (b : 0<u) (r : n≤t)
    (s : u*t≤n*n) (f : 0≤h) (g : h*n≤m*u) :
    h*t≤m*n ∧ h*(t-n)≤m*(n-u) := by
  have l : h*t≤m*n := by
    have i := Int.mul_le_mul_of_nonneg_right g (by omega : 0≤t)
    have j := Int.mul_le_mul_of_nonneg_left s (show 0≤m by
      apply Int.le_of_mul_le_mul_right _ b
      rw [Int.zero_mul]
      exact Int.le_trans (Int.mul_nonneg f (Int.le_of_lt a)) g)
    rw [Int.mul_assoc,Int.mul_assoc,Int.mul_left_comm h] at i
    rw [Int.mul_left_comm m n] at j
    exact Int.le_of_mul_le_mul_left (Int.le_trans i j) a
  refine ⟨l,?_⟩
  have d : u≤n := by
    have := Int.mul_le_mul_of_nonneg_left r (Int.le_of_lt b)
    exact Int.le_of_mul_le_mul_right (Int.le_trans this s) a
  have x := Int.mul_le_mul_of_nonneg_left s f
  have y := Int.mul_le_mul_of_nonneg_left l (show 0≤n-u by omega)
  apply Int.le_of_mul_le_mul_left _ a
  have z : 0≤n*(m*(n-u))-n*(h*(t-n)) := by
    rw [show n*(m*(n-u)) - n*(h*(t-n)) =
      ((n-u)*(m*n)-(n-u)*(h*t))+(h*(n*n)-h*(u*t)) by ipoly]
    omega
  omega

theorem price (d : Below R H) (p : Peak R H a) (k : D a) {h m : Int}
    (f : 0≤h) (g : h*E H≤m*E (drop H a)) :
    h*T H≤m*E H ∧ h*(T H-E H)≤m*(E H-E (drop H a)) := by
  obtain ⟨u,v⟩ := c.first_estimate d p k
  exact first_algebra (c.pos d) (c.pos (below_drop d p)) u v f g

#print axioms Insertion.Cuts.Stop.price
end Stop
end
end Insertion.Cuts
