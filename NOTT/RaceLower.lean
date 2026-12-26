import NOTT.PairRace
set_option backward.isDefEq.respectTransparency false
/- A point can win immediately, or after one other choice. -/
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

variable (w : World R A K L)
include w

theorem race_first (h : Below (rev R) H) (p : Available R H x) (q : H y) (e : x≠y) :
    remaining R A K L (drop H x)≤race R A K L x y H := by
  rw [race_step w h p.1 q e]
  have t := pick w.roster.unique x (remaining R A K L (drop H x))
  rw [if_pos (w.roster.covers x)] at t
  rw [←t]
  apply Finite.mono
  intro i _
  by_cases a : i=x
  · subst i
    rw [runPart,if_pos p,if_pos rfl,if_pos rfl]
    exact Int.le_refl _
  rw [if_neg a];exact run_nn _ _ _ _ _ _ _ _

theorem race_second (h : Below (rev R) H) (p : Available R H x)
    (q : Available R H y) (e : x≠y) {C D : Int} (v : 0≤D)
    (f : C*remaining R A K L H≤D*remaining R A K L (drop H x)) :
    let E := remaining R A K L
    D*E (drop H x)+C*(E H-E (drop H x)-E (drop H y))≤D*race R A K L x y H := by
  let E := remaining R A K L
  let X := E (drop H x)
  let Y := E (drop H y)
  have g : E H=tally A (Ideals.part E (rev R) H) := (w.dual_world.counter.last h ⟨_,p.1⟩).symm
  have z : C*E H + D*X ≤ D*race R A K L x y H + (C*X+C*Y) := by
    rw [g,race_step w h p.1 q.1 e]
    have i : ∀ a m, m=tally A (fun j => if j=a then m else 0) := by
      intro a m;rw [pick w.roster.unique,if_pos (w.roster.covers a)]
    rw [i x (D*X),i x (C*X),i y (C*Y),←scale,←scale,←plus,←plus,←plus]
    apply Finite.mono
    intro a _
    by_cases k : a=x
    · subst a
      rw [if_pos rfl,if_pos rfl,if_neg e,runPart,if_pos p,if_pos rfl,
        active (show Peak (rev R) H x from p)]
      change C*X+D*X≤D*X+(C*X+0)
      omega
    rw [if_neg k,if_neg k]
    by_cases l : a=y
    · subst a
      rw [if_pos rfl,runPart,if_pos q,if_neg k,if_pos rfl,
        active (show Peak (rev R) H y from q)]
      change C*Y+0≤D*0+(0+C*Y)
      omega
    rw [if_neg l,Int.zero_add,Int.add_zero,Int.add_zero,runPart]
    by_cases b : Available R H a
    · rw [active (show Peak (rev R) H a from b),if_pos b,if_neg k,if_neg l]
      have j := Opening.above h b
      have a1 := retain (R:=rev R) p (Ne.symm k)
      have a2 := retain (R:=rev R) q (Ne.symm l)
      exact Int.le_trans (Opening.increasing_floor w h j (fun _ z => z.1) a1.1 p v f)
        (Int.mul_le_mul_of_nonneg_left (race_first w j a1 a2.1 e) v)
    rw [if_neg b,Ideals.part,if_neg (show ¬Peak (rev R) H a from b)]
    simp
  change D*X+C*(E H-X-Y)≤D*race R A K L x y H
  rw [Int.mul_sub,Int.mul_sub]
  omega

theorem race_pair (h : Below (rev R) H) (p : Available R H x)
    (q : Available R H a) (l : x≠a) (e : x≠y) (k : a≠y) (b : H y) :
    remaining R A K L (drop H x)+race R A K L x y (drop H a)≤race R A K L x y H := by
  rw [race_step w h p.1 b e]
  have i : ∀ a m, m=tally A (fun j => if j=a then m else 0) := by
    intro a m;rw [pick w.roster.unique,if_pos (w.roster.covers a)]
  rw [i x (remaining _ _ _ _ _),i a (race _ _ _ _ _ _ _),←plus]
  apply Finite.mono
  intro j _
  by_cases z : j=x
  · subst j;rw [if_pos rfl,if_neg l,runPart,if_pos p,if_pos rfl,Int.add_zero];exact Int.le_refl _
  rw [if_neg z,Int.zero_add]
  by_cases v : j=a
  · subst j;rw [if_pos rfl,runPart,if_pos q,if_neg z,if_neg k];exact Int.le_refl _
  rw [if_neg v]
  exact run_nn _ _ _ _ _ _ _ _

#print axioms Insertion.Cuts.race_second
#print axioms Insertion.Cuts.race_pair
end
end Insertion.Cuts
