import NOTT.DisjointStarts
set_option backward.isDefEq.respectTransparency false
/- Compare the two orders after removing their respective immediate
   starts. Use persistence under deletion of any third point. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev dual)
variable {t : α} {m : Nat}

open Opening (above)

variable (w : World R A K L)
include w

theorem race_sum (e : Below (rev R) H) (p : H a) (q : H b) (n : a≠b) :
    race R A K L a b H+race R A K L b a H=remaining R A K L H := by
  unfold race pay
  rw [←plus]
  have u : remaining R A K L H=tally (pages (rev R) A (dual K L) H) (fun _ => 1) := by
    rw [const,Int.mul_one];rfl
  rw [u]
  apply equal
  intro f v
  have f1 := ((w.dual_world.book e).lists _).mp v
  have z : f a≠f b := fun i => n (f1.inject a b p q i)
  split <;> split <;> omega

theorem one_le (e : Below (rev R) H) (p : Available R H a) :
    remaining R A K L (drop H a)≤remaining R A K L H := by
  have g := pick w.roster.unique a (remaining R A K L (drop H a))
  rw [if_pos (w.roster.covers a)] at g
  rw [←g]
  apply Int.le_trans _ (w.dual_world.counter.budget e)
  apply Finite.mono
  intro t _
  by_cases z : t=a
  · subst t
    rw [if_pos rfl,active (show Peak (rev R) H a from p)];exact Int.le_refl _
  rw [if_neg z]
  exact w.dual_world.counter.nn e t

theorem excess_rate (e : Below (rev R) H) (p : Available R H a) (q : Available R H b)
    (n : a≠b) (z : remaining R A K L (drop H a)≤2*remaining R A K L (drop (drop H a) b)) :
    let E := remaining R A K L
    race R A K L a b H-E (drop H a)≤2*(race R A K L b a H-E (drop H b)) := by
  let E := remaining R A K L
  let X := race R A K L a b
  let Y := race R A K L b a
  suffices ∀ k (U : α → Prop), card A U=k → Below (rev R) U → Available R U a →
      Available R U b → E (drop U a)≤2*E (drop (drop U a) b) →
      X U-E (drop U a)≤2*(Y U-E (drop U b)) ∧ X U≤2*Y U from
    (this _ _ rfl e p q z).1
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro U r h x y m
    have s : X U+2*E (drop U b) ≤ 2*Y U+E (drop U a) := by
      have v : ∀ i c, c=tally A (fun t => if t=i then c else 0) := by
        intro i c;rw [pick w.roster.unique,if_pos (w.roster.covers _)]
      unfold X Y
      rw [race_step w h x.1 y.1 n,race_step w h y.1 x.1 (Ne.symm n),
        v b (2*E (drop U b)),v a (E (drop U a)),←scale,←plus,←plus]
      apply Finite.mono
      intro i _
      by_cases ia : i=a
      · subst i
        simp [runPart,n,x,E]
      by_cases ib : i=b
      · subst i
        simp [runPart,Ne.symm n,y,E]
      rw [if_neg ia,if_neg ib,Int.add_zero,Int.add_zero,runPart,runPart]
      by_cases i1 : Available R U i
      · rw [if_pos i1,if_pos i1,if_neg ia,if_neg ib,if_neg ia,if_neg ib]
        have h1 := above h i1
        have a1 := retain (R:=rev R) x (Ne.symm ia)
        have b1 := retain (R:=rev R) y (Ne.symm ib)
        have k1 := above h1 a1
        have u : 1*E (drop (drop U i) a)≤2*E (drop (drop (drop U i) a) b) :=
          Opening.increasing_floor w (above h x) k1 (fun _ j => ⟨j.1.1,j.2⟩)
            ⟨b1.1,Ne.symm n⟩ (retain (R:=rev R) y (Ne.symm n)) (by decide)
            (by rw [Int.one_mul];exact m)
        rw [Int.one_mul] at u
        exact (ih (card A (drop U i)) (by have := card_drop w.roster i1.1;omega)
          _ rfl h1 a1 b1 u).2
      simp [i1]
    have u : E (drop (drop U b) a)≤E (drop U b) :=
      one_le w (above h y) (retain (R:=rev R) x n)
    rw [commute] at u
    omega

#print axioms Insertion.Cuts.excess_rate
end
end Insertion.Cuts
