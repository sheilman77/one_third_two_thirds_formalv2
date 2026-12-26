import NOTT.StopBound
import NOTT.TripleOpening
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Opening
open Rank Rank.One Ideals Classical Finite
open Ranked (rev)
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}
variable {U H : α → Prop} {a b c : α}

open Cuts (rank_stop ranks draw)

abbrev time (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int)) :=
  ranks (rev R) A (Ranked.dual K L)

variable (w : World R A K L)
include w

theorem duration (x : α) : time R A K L x full=mean L x+↑L.length := by
  rw [time,ranks,full_eq,w.dual_world.all_words,Ranked.dual,mapped,mean]
  have e : (L.length:Int)=tally L (fun _ => 1) := by rw [const,Int.mul_one]
  rw [e,←plus]
  apply equal
  intro f _
  rw [Cuts.rankTime,whole,w.size,Ranked.turn]
  omega
where full_eq : (full : α → Prop)=(fun _ => True) := rfl

theorem duration_bound (d : Below (rev R) U) (p : Available R U a)
    {h m : Int} (f : 0≤h) (g : h*remaining R A K L U≤m*remaining R A K L (drop U a)) :
    h*time R A K L a U≤m*remaining R A K L U ∧
    h*(time R A K L a U-remaining R A K L U)≤
      m*(remaining R A K L U-remaining R A K L (drop U a)) :=
  (rank_stop w.dual_world a).price d p rfl f g

theorem increasing_floor (d : Below (rev R) U) (e : Below (rev R) H)
    (s : Ideals.Sub H U) (k : H a) (p : Available R U a) {h m : Int} (f : 0≤m)
    (g : h*remaining R A K L U≤m*remaining R A K L (drop U a)) :
    h*remaining R A K L H≤m*remaining R A K L (drop H a) := by
  have u := Int.mul_le_mul_of_nonneg_left (w.increasing d e s k p) f
  have t := Int.mul_le_mul_of_nonneg_left g (Int.le_of_lt
    (show 0<remaining R A K L H from w.dual_world.pos e))
  rw [Int.mul_left_comm m,Int.mul_left_comm m (remaining R A K L U)] at u
  rw [Int.mul_left_comm _ h,Int.mul_comm (remaining R A K L H) (remaining R A K L U),
    Int.mul_left_comm h] at t
  exact Int.le_of_mul_le_mul_left (Int.le_trans t u) (w.dual_world.pos d)

theorem one_choice (d : Below (rev R) U) (p : Available R U a)
    (g : ∀ t, Available R U t → t=a) :
    remaining R A K L U=remaining R A K L (drop U a) := by
  have e := w.dual_world.counter.last d ⟨a,p.1⟩
  let F := remaining R A K L
  have k : tally A (Ideals.part F (rev R) U)=
      tally A (fun t => if t=a then F (drop U a) else 0) := by
    apply equal
    intro t _
    by_cases v : t=a
    · subst t;rw [if_pos rfl,active (show Peak (rev R) U a from p)]
    rw [if_neg v]
    exact if_neg (fun h => v (g t h))
  rw [pick w.roster.unique,if_pos (w.roster.covers a)] at k
  exact e.symm.trans k

theorem time_two (d : Below (rev R) U) (p : Available R U a)
    (q : Available R U b) (l : a≠b)
    (g : ∀ t, Available R U t → t=a ∨ t=b) (x : α) :
    time R A K L x U=remaining R A K L U+
      (if a=x then 0 else time R A K L x (drop U a))+
      (if b=x then 0 else time R A K L x (drop U b)) := by
  let T := time R A K L x
  let G := fun t => if t=x then 0 else T (drop U t)
  have e : tally A (draw (rev R) T (fun t => t=x) U)=
      tally A (fun t => (if t=a then G a else 0)+(if t=b then G b else 0)) := by
    apply equal
    intro t _
    by_cases h : Peak (rev R) U t
    · rcases g t h with rfl|rfl
      · rw [if_neg l]
        by_cases m : t=x <;> simp [G,draw,h,m]
      rw [if_neg (Ne.symm l)]
      by_cases m : t=x <;> simp [G,draw,h,m]
    have z : t≠a := fun e => h (e.symm ▸ (show Peak (rev R) U a from p))
    have u : t≠b := fun e => h (e.symm ▸ (show Peak (rev R) U b from q))
    simp [draw,h,z,u]
  rw [plus,pick w.roster.unique,if_pos (w.roster.covers _),
    pick w.roster.unique,if_pos (w.roster.covers _)] at e
  rw [Int.add_assoc]
  exact ((rank_stop w.dual_world x).recurs d).trans (congrArg _ e)

theorem time_one (d : Below (rev R) U) (p : Available R U a)
    (g : ∀ t, Available R U t → t=a) (x : α) :
    time R A K L x U=remaining R A K L U+
      (if a=x then 0 else time R A K L x (drop U a)) := by
  let T := time R A K L x
  let G := if a=x then 0 else T (drop U a)
  have e : tally A (draw (rev R) T (fun t => t=x) U)=
      tally A (fun t => if t=a then G else 0) := by
    apply equal
    intro t _
    by_cases h : Peak (rev R) U t
    · have v := g t h
      subst t
      by_cases m : a=x <;> simp [G,draw,h,m]
    have z : t≠a := fun e => h (e.symm ▸ (show Peak (rev R) U a from p))
    simp [draw,h,z]
  rw [pick w.roster.unique,if_pos (w.roster.covers _)] at e
  exact ((rank_stop w.dual_world x).recurs d).trans (congrArg _ e)

#print axioms Insertion.Opening.duration
#print axioms Insertion.Opening.duration_bound
#print axioms Insertion.Opening.time_two
end
end Insertion.Opening
