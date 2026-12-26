import NOTT.ExposeInsert

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {E T : (α → Prop) → Int}

namespace Exposure
variable (c : Exposure R A a E T)
include c

theorem square (d : Below R U) (p : Peak R U a) :
    E U*E U ≤ E (drop U a)*(T U-E U) := by
  suffices ∀ n : Nat, ∀ S, card A S=n → Below R S → Peak R S a →
      E S*E S ≤ E (drop S a)*(T S-E S) from this _ _ rfl d p
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro S t h q
    let x := E (drop S a)
    let y := E S
    have g : tally A (fun i => (x*x+2*x*(y-x))*part E R S i) ≤
        tally A (fun i => x*x*step R T a S i+(y-x)*(y-x)*part E R (drop S a) i+
          x*x*(y-x)*mark a i) := by
      apply Finite.mono
      intro i _
      apply c.square_row h q
      intro j e z
      have := card_drop c.roster e.1
      exact ih (card A (drop S j)) (by omega) _ rfl (below_drop h e) (retain q (Ne.symm z))
    have e : tally A (step R T a S)=T S-y := by have := c.recurs h;unfold y;omega
    have f : (y-x)*(y-x)*tally A (part E R (drop S a)) ≤ (y-x)*(y-x)*x :=
      Int.mul_le_mul_of_nonneg_left (c.toCounter.budget (below_drop h q)) (single _)
    rw [scale,plus,plus,scale,scale,scale,c.last h ⟨_,q.1⟩,marked c.roster,Int.mul_one,e] at g
    change (x*x+2*x*(y-x))*y ≤ _ at g
    have a1 : 0 ≤ x*x*(T S-y)+(y-x)*(y-x)*x+x*x*(y-x)-(x*x+2*x*(y-x))*y := by omega
    rw [show x*x*(T S-y)+(y-x)*(y-x)*x+x*x*(y-x)-(x*x+2*x*(y-x))*y =
        x*(x*(T S-y))-x*(y*y) by ipoly] at a1
    exact Int.le_of_mul_le_mul_left (show x*(y*y) ≤ x*(x*(T S-y)) by omega)
      (c.pos (below_drop h q))

/-- Available label a, after restricting U to H. In forward order
    this is the lower bound for the chance of choosing a next. -/
theorem available (d : Below R U) (e : Below R H) (s : Sub H U) (p : Peak R H a) :
    E U*E H ≤ (T U-E U)*E (drop H a) := by
  have x := c.monotone d e s p.1
  have y := c.square e p
  have z := Int.mul_le_mul_of_nonneg_left y (Int.le_of_lt (c.pos d))
  have r := Int.mul_le_mul_of_nonneg_right x (Int.le_of_lt (c.pos (below_drop e p)))
  apply Int.le_of_mul_le_mul_left _ (c.pos e)
  rw [show E H*(E U*E H)=E U*(E H*E H) by ipoly,
    show E H*((T U-E U)*E (drop H a)) =
      E H*T U*E (drop H a)-E U*E (drop H a)*E H by ipoly]
  rw [show E U*(E (drop H a)*(T H-E H)) =
    E U*T H*E (drop H a)-E U*E (drop H a)*E H by ipoly] at z
  omega

#print axioms Insertion.Ideals.Exposure.square
#print axioms Insertion.Ideals.Exposure.available
end Exposure
end Insertion.Ideals
