import NOTT.Survival
set_option backward.isDefEq.respectTransparency false
/- The number of residual listings in which x comes before y.
   Reverse page coordinates are larger for earlier labels. -/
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

def race (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (x y : α) (H : α → Prop) :=
  pay (rev R) A (dual K L) H (fun f => if f y<f x then 1 else 0)

def runPart (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (x y : α) (H : α → Prop) (t : α) :=
  if Available R H t then
    if t=x then remaining R A K L (drop H t)
    else if t=y then 0 else race R A K L x y (drop H t)
  else 0

variable (w : World R A K L)
include w

theorem race_full (x y : α) : race R A K L x y Opening.full=
    tally L (fun f => if f x<f y then 1 else 0) := by
  rw [race,pay,show (Opening.full : α → Prop)=(fun _ => True) from rfl,
    w.dual_world.all_words,dual,mapped]
  apply equal
  intro f _
  rw [Ranked.turn,Ranked.turn]
  split <;> split <;> omega

theorem race_step (e : Below (rev R) H) (ha : H x) (hb : H y) (n : x≠y) :
    race R A K L x y H=tally A (runPart R A K L x y H) := by
  rw [race,page_recursion w.dual_world e ⟨_,ha⟩]
  apply equal
  intro t _
  rw [splitAt,runPart]
  by_cases p : Available R H t
  · have q : Peak (rev R) H t := p
    rw [if_pos q,if_pos p]
    have k := card_drop w.roster p.1
    have z := w.dual_world.book (below_drop e q)
    by_cases a : t=x
    · subst t
      rw [if_pos rfl]
      have h : remaining R A K L (drop H x)=pay (rev R) A (dual K L) (drop H x) (fun _ => 1) := by
        rw [pay,const,Int.mul_one];rfl
      rw [h]
      apply equal
      intro f v
      have := ((z.lists _).mp v).inRange y ⟨hb,Ne.symm n⟩
      rw [Ideals.put,Ideals.put,if_neg (Ne.symm n),if_pos rfl,if_pos (by omega)]
    rw [if_neg a]
    by_cases b : t=y
    · subst t
      rw [if_pos rfl]
      apply Eq.trans _ (zero (pages (rev R) A (dual K L) (drop H y)))
      apply equal
      intro f v
      have := ((z.lists _).mp v).inRange x ⟨ha,n⟩
      rw [Ideals.put,Ideals.put,if_neg n,if_pos rfl,if_neg (by omega)]
    rw [if_neg b]
    apply equal
    intro f _
    rw [Ideals.put,Ideals.put,if_neg (Ne.symm a),if_neg (Ne.symm b)]
  rw [if_neg (show ¬Peak (rev R) H t from p),if_neg p]

omit w in
theorem race_nn (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (x y : α) (H : α → Prop) : 0≤race R A K L x y H :=
  Finite.positive (fun _ _ => by split <;> omega)

omit w in
theorem run_nn (R : α → α → Prop) (A : List α) (K : Nat) (L : List (α → Int))
    (x y : α) (H : α → Prop) (t : α) : 0≤runPart R A K L x y H t := by
  unfold runPart
  split <;> first | omega | skip
  split
  · exact Int.ofNat_nonneg _
  split
  · omega
  exact race_nn _ _ _ _ _ _ _

#print axioms Insertion.Cuts.race_step
end
end Insertion.Cuts
