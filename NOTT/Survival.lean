import NOTT.PageRecursion
set_option backward.isDefEq.respectTransparency false
/- A geometric estimate survives arbitrary previous choices as long
   as the given point stays available. -/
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

abbrev tail (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int)) :=
  survive (rev R) A (dual K L)
variable {c d : Int}

variable (w : World R A K L)
include w

theorem geometric (m : Nat) (v : 0≤c) (z : 0≤d) (e : Below (rev R) H)
    (q : Available R H a)
    (h : (d-c)*remaining R A K L H≤d*remaining R A K L (drop H a)) :
    d^m*tail R A K L a m H≤c^m*remaining R A K L H := by
  let E := remaining R A K L
  induction m generalizing H with
  | zero =>
    rw [tail,survive_zero w.dual_world e q.1]
    simp [remaining]
  | succ m ih =>
    let G := draw (rev R) (tail R A K L a m) (fun i => i=a) H
    have u : d^m*tally A G + c^m*E (drop H a)≤c^m*E H := by
      have g : c^m*E (drop H a)=tally A (fun t => if t=a then c^m*E (drop H a) else 0) := by
        rw [pick w.roster.unique,if_pos (w.roster.covers a)]
      have t : E H=tally A (Ideals.part E (rev R) H) :=
        (w.dual_world.counter.last e ⟨a,q.1⟩).symm
      rw [g,t,←scale,←scale,←plus]
      apply Finite.mono
      intro i _
      by_cases k : i=a
      · subst i
        rw [if_pos rfl,active (show Peak (rev R) H a from q)]
        simp [G,draw]
      rw [if_neg k,Int.add_zero]
      by_cases f : Peak (rev R) H i
      · rw [active f]
        have n := retain (R:=rev R) q (Ne.symm k)
        have b := below_drop e f
        have s := Opening.increasing_floor w e b (fun _ t => t.1) n.1 q z h
        rw [show G i=tail R A K L a m (drop H i) from if_pos ⟨f,k⟩]
        exact ih b n s
      simp [G,draw,f,Ideals.part]
    have t := Int.mul_le_mul_of_nonneg_left u z
    have k := Int.mul_le_mul_of_nonneg_left h (show 0≤c^m from Int.pow_nonneg v)
    rw [Int.mul_add,←Int.mul_assoc,Int.mul_comm d (d^m),
        Int.mul_left_comm d (c^m),Int.mul_left_comm d (c^m)] at t
    rw [Int.sub_mul,Int.mul_sub,←Int.mul_assoc (c^m) c] at k
    rw [tail,survive_step w.dual_world e q.1,Int.pow_succ,Int.pow_succ]
    change d^m*d*tally A G≤c^m*c*E H
    change c^m*(d*E H)-c^m*c*E H≤c^m*(d*E (drop H a)) at k
    omega

theorem tail_full (a : α) (m : Nat) :
    tail R A K L a m Opening.full=tally L (fun f => if (m:Int)≤f a then 1 else 0) := by
  rw [tail,survive,pay,show (Opening.full : α → Prop)=(fun _ => True) from rfl,
    w.dual_world.all_words,dual,mapped]
  apply equal
  intro f _
  rw [rankTime,whole,w.size,Ranked.turn]
  split <;> split <;> omega
#print axioms Insertion.Cuts.geometric
end
end Insertion.Cuts
