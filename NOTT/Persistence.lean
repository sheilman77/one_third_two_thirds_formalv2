import NOTT.PrefixRows
import NOTT.RankRows

/- Mode 0. An exterior minimum stays available and has first
   probability strictly larger than 1/28 at every named prefix. -/
namespace Insertion.Score
open Rank Rank.One Ranked Trace Certificate Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
variable {α : Type} {R : α → α → Prop} {D : α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {i j k n : Nat}

open Ideals
variable {x y : Key R D} {a : α}

variable (w : World R A K L)
include w

theorem first_count (a : α) :
    pick_next R A K L (fun _ => True) a =
      tally L (fun f => if f a=0 then 1 else 0) := by
  have t := w.dual_world.count_last (H:=fun _ => True) (fun _ _ _ _ => trivial) a
  rw [w.dual_world.all_words,dual,mapped] at t
  apply Eq.trans t.symm
  apply equal
  intro f _
  rw [Ideals.finish,whole,w.size,Ranked.turn]
  simp only [true_and]
  split <;> split <;> omega

theorem minimum_mass (b : ∀ j, ¬R j a) :
    remaining R A K L (drop (fun _ => True) a)=M R L a := by
  have p : Available R (fun _ => True) a := ⟨trivial,fun j _ => b j⟩
  rw [←take_next K A L p,first_count w,M]
  apply equal
  intro f _
  have g : Lower R id f a 0 := ⟨Int.le_refl _,fun j h => False.elim (b j h),Or.inl rfl⟩
  simp only [Rank.wait,g.eq,Placement.early]
  split <;> split <;> omega

theorem catches (x : Key R D) (n : ¬D a) (v : Available R (rest x.has) a) :
    remaining R A K L (drop (rest x.has) a) ≤ stop A K L x := by
  let U := rest x.has
  have d := rest_below x.ideal
  have t := w.out_cost d D
  have p : tally A (fun i => if i=a then other R A K L D U a else 0) ≤
      tally A (other R A K L D U) := by
    apply Finite.mono
    intro i _
    by_cases e : i=a
    · subst i;rw [if_pos rfl];exact Int.le_refl _
    rw [if_neg e];exact w.other_nn d D i
  rw [pick w.roster.unique,if_pos (w.roster.covers _)] at p
  apply Int.le_trans _ t
  apply Int.le_trans _ p
  unfold U
  rw [other,if_neg n,take_next _ _ _ v]
  exact Int.le_refl _

theorem mode_zero (s : Profile R K L g) (x : Key R D) (n : ¬D a) (b : ∀ j, ¬R j a) :
    start A K L x < 28*stop A K L x := by
  let U := rest x.has
  have p : Available R (fun _ => True) a := ⟨trivial,fun j _ => b j⟩
  have q : U a := fun r => n (x.named _ r)
  have v := w.increasing (fun _ _ _ _ => trivial) (rest_below x.ideal) (fun _ _ => trivial) q p
  rw [w.initial,minimum_mass w b] at v
  have z : 0 < start A K L x := w.dual_world.pos (rest_below x.ideal)
  have u := Int.mul_lt_mul_of_pos_left (s.mass a) z
  have e := catches w x n ⟨q,fun j _ => b j⟩
  have f := Int.mul_le_mul_of_nonneg_left e (Int.le_of_lt s.hyp.size)
  have l : ↑L.length*start A K L x < ↑L.length*(28*stop A K L x) := by
    rw [Int.mul_comm (start A K L x),Int.mul_left_comm] at u
    rw [Int.mul_left_comm]
    unfold start at *
    omega
  exact Int.lt_of_mul_lt_mul_left l (Int.le_of_lt s.hyp.size)

theorem persist_min (m : Model R A D) (s : Profile R K L g) (x : Key R D)
    (n : ¬D a) (b : ∀ j, ¬R j a) {u : Int} (h : 0 ≤ u) {t c : Key R D → Int}
    (v : Balance m L (unitAt x u) (unitAt x (-(28*u))) t c) : (emit m c).bound R D L := by
  apply persist m w x _ v
  rw [Int.mul_comm 28,Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_left (Int.le_of_lt (mode_zero w s x n b)) h

#print axioms Insertion.Score.mode_zero
#print axioms Insertion.Score.persist_min
end
end Insertion.Score
