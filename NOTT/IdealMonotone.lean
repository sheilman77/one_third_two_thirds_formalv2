import NOTT.IdealLeaf
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {E : (α → Prop) → Int}
namespace Counter
variable (c : Counter R A E)
include c

theorem run (d : Below R U) (ih : ∀ t, Peak R U t → Diamond R E (drop U t)) :
    Diamond R E U := by
  intro a b p q n
  let X := drop U a
  let Y := drop U b
  let H := drop X b
  have x := below_drop d p
  have y := below_drop d q
  have h := below_drop x (retain q (Ne.symm n))
  have ht := c.pos h
  have v : tally A (fun t => E H*(E Y*part E R X t+E X*part E R Y t)) ≤
      tally A (fun t => E H*E H*part E R U t+E X*E Y*part E R H t) :=
    Finite.mono (fun t _ => c.leaf d p q n ih t)
  rw [scale,plus,scale,scale,plus,scale,scale,
    c.last x ⟨b,q.1,Ne.symm n⟩,c.last y ⟨a,p.1,n⟩,c.last d ⟨a,p.1⟩] at v
  have u := Int.mul_le_mul_of_nonneg_left (c.budget h)
    (Int.mul_nonneg (Int.le_of_lt (c.pos x)) (Int.le_of_lt (c.pos y)))
  have e := Int.le_trans v (Int.add_le_add_left u (E H*E H*E U))
  change E H*(E Y*E X+E X*E Y) ≤ E H*E H*E U+E X*E Y*E H at e
  rw [show E H*(E Y*E X+E X*E Y)=E H*(E X*E Y)+E X*E Y*E H by ipoly,
      show E H*E H*E U=E H*(E U*E H) by ipoly] at e
  exact Int.le_of_mul_le_mul_left (show E H*(E X*E Y) ≤ E H*(E U*E H) by omega) ht

theorem deletion (d : Below R U) : Diamond R E U := by
  suffices ∀ m : Nat, ∀ S, card A S=m → Below R S → Diamond R E S from this _ _ rfl d
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro S q h
    apply c.run h
    intro t ht
    apply ih _ _ (drop S t) rfl (below_drop h ht)
    have := card_drop c.roster ht.1
    omega

omit c in
theorem ratio_compose {u v h x y z : Int} (pv : 0 < v) (pu : 0 < u) (ph : 0 < h)
    (l : v*x ≤ u*y) (r : h*y ≤ v*z) : h*x ≤ u*z := by
  apply Int.le_of_mul_le_mul_left _ pv
  rw [Int.mul_left_comm,Int.mul_left_comm v u]
  exact Int.le_trans (Int.mul_le_mul_of_nonneg_left l (Int.le_of_lt ph))
    (by rw [Int.mul_left_comm];exact Int.mul_le_mul_of_nonneg_left r (Int.le_of_lt pu))

theorem monotone (d : Below R U) (e : Below R H) (s : Sub H U) (k : H a) :
    E H*part E R U a ≤ E U*part E R H a := by
  suffices ∀ m : Nat, ∀ S, card A S=m → Below R S → Sub H S →
      E H*part E R S a ≤ E S*part E R H a from this _ _ rfl d s
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro S t h sub
    by_cases z : ∃ b, S b ∧ ¬H b
    · obtain ⟨b,q,v⟩ := pick_peak c.strict c.roster e z
      have u := below_drop h q
      have g := card_drop c.roster q.1
      have f := ih (card A (drop S b)) (by omega) _ rfl u (sub_drop sub v)
      have w := c.ratio h (c.deletion h) q (show a ≠ b by intro y;subst b;contradiction)
      exact ratio_compose (c.pos u) (c.pos h) (c.pos e) w f
    have y : S=H := by
      funext b
      apply propext
      exact ⟨fun v => by by_cases j : H b;exact j;exact False.elim (z ⟨b,v,j⟩),sub b⟩
    rw [y]
    omega

#print axioms Insertion.Ideals.Counter.deletion
#print axioms Insertion.Ideals.Counter.monotone
end Counter
end Insertion.Ideals
