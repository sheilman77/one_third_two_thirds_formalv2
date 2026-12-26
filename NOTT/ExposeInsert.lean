import NOTT.Exposure

namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {E T : (α → Prop) → Int}

theorem carry (_p : Peak R U a) (q : Peak R (drop U a) t) (n : ¬R t a) :
    Peak R U t := by
  refine ⟨q.1.1,?_⟩
  intro y h
  by_cases k : y=a
  · rw [k];exact n
  exact q.2 _ ⟨h,k⟩

theorem major {x h u v z : Int} (g : 0<v) (l : u*u ≤ v*(z-u)) :
    (x*x+2*x*(h-x))*u ≤ x*x*z+(h-x)*(h-x)*v := by
  have e := Int.add_nonneg (single (x*u-(h-x)*v))
    (Int.mul_nonneg (single x) (show 0 ≤ v*(z-u)-u*u by omega))
  rw [show (x*u-(h-x)*v)*(x*u-(h-x)*v)+x*x*(v*(z-u)-u*u)=
    v*(x*x*z+(h-x)*(h-x)*v)-v*((x*x+2*x*(h-x))*u) by ipoly] at e
  apply Int.le_of_mul_le_mul_left _ g;omega

noncomputable def mark (a t : α) : Int := if t=a then 1 else 0

theorem marked (r : Roster A) (a : α) : tally A (mark a) = 1 := by
  unfold mark
  rw [pick r.unique,if_pos (r.covers a)]

namespace Exposure
variable (c : Exposure R A a E T)
include c

theorem monotone (d : Below R U) (e : Below R H) (s : Sub H U) (k : H a) :
    E U*T H ≤ E H*T U := by
  suffices ∀ n : Nat, ∀ S, card A S=n → Below R S → Sub H S →
      E S*T H ≤ E H*T S from this _ _ rfl d s
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro S t h v
    by_cases z : ∃ b, S b ∧ ¬H b
    · obtain ⟨b,q,r⟩ := pick_peak c.strict c.roster e z
      have u := below_drop h q
      have g := card_drop c.roster q.1
      have f := ih (card A (drop S b)) (by omega) _ rfl u (sub_drop v r)
      have w := c.deletion h b q (fun l => r (e _ _ k l))
      apply Int.le_of_mul_le_mul_left _ (c.pos u)
      rw [Int.mul_left_comm,Int.mul_left_comm (E (drop S b)) (E H)]
      exact Int.le_trans (Int.mul_le_mul_of_nonneg_left f (Int.le_of_lt (c.pos h)))
        (by rw [Int.mul_left_comm];exact Int.mul_le_mul_of_nonneg_left w (Int.le_of_lt (c.pos e)))
    have y : S=H := by
      funext b;apply propext
      exact ⟨fun v => by by_cases j : H b;exact j;exact False.elim (z ⟨b,v,j⟩),v b⟩
    rw [y];omega

theorem insertion (d : Below R U) (p : Peak R U a) : T (drop U a) = E U := by
  suffices ∀ n : Nat, ∀ S, card A S=n → Below R S → Peak R S a →
      T (drop S a)=E S from this _ _ rfl d p
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro S t h q
    have v : tally A (part E R S) =
        tally A (fun i => E (drop S a)*mark a i + step R T a (drop S a) i) := by
      apply equal
      intro i _
      by_cases x : i=a
      · subst i
        have r : ¬Peak R (drop S a) a := fun k => k.1.2 rfl
        simp [active q,mark,step,r]
      rw [mark,if_neg x,Int.mul_zero,Int.zero_add,step]
      by_cases y : Peak R S i
      · have r := retain q (Ne.symm x)
        have := card_drop c.roster y.1
        have j := ih (card A (drop S i)) (by omega) _ rfl (below_drop h y) r
        rw [if_pos ⟨retain y x,y.2 _ q.1⟩,commute S a i,j,active y]
      · rw [if_neg (fun z => y (carry q z.1 z.2)),part,if_neg y]
    rw [c.last h ⟨a,q.1⟩,plus,scale,marked c.roster,Int.mul_one] at v
    rw [c.recurs (below_drop h q)]
    exact v.symm

theorem square_row (d : Below R U) (p : Peak R U a)
    (ih : ∀ t, Peak R U t → t ≠ a → E (drop U t)*E (drop U t) ≤
      E (drop (drop U t) a)*(T (drop U t)-E (drop U t))) (t : α) :
    let x := E (drop U a)
    let h := E U
    (x*x+2*x*(h-x))*part E R U t ≤ x*x*step R T a U t+
      (h-x)*(h-x)*part E R (drop U a) t + x*x*(h-x)*mark a t := by
  dsimp -failIfUnchanged only
  by_cases v : t=a
  · subst t
    rw [active p,removed,mark,if_pos rfl,step,if_pos ⟨p,c.strict.irrefl a⟩,c.insertion d p]
    exact (show ∀ x h : Int, (x*x+2*x*(h-x))*x ≤ x*x*h+(h-x)*(h-x)*0+x*x*(h-x)*1 by
      intro x h
      rw [show (x*x+2*x*(h-x))*x=x*x*h+(h-x)*(h-x)*0+x*x*(h-x)*1 by ipoly]
      omega) _ _
  rw [mark,if_neg v,Int.mul_zero,Int.add_zero]
  by_cases q : Peak R U t
  · rw [active q,active (retain q v),step,if_pos ⟨q,q.2 a p.1⟩,commute U a t]
    exact major (c.pos (below_drop (below_drop d q) (retain p (Ne.symm v)))) (ih _ q v)
  rw [part,if_neg q,Int.mul_zero]
  exact Int.add_nonneg (Int.mul_nonneg (single _) (c.time_step d t))
    (Int.mul_nonneg (single _) (c.toCounter.nn (below_drop d p) t))

#print axioms Insertion.Ideals.Exposure.insertion
end Exposure
end Insertion.Ideals
