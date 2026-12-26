import NOTT.DelaySurvival
set_option backward.isDefEq.respectTransparency false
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

theorem step_h (d : Below R H) (a : α) (h : ∃ t, H t) (m : Nat) :
    survive R A L a (m+1) H=tally A (draw R (survive R A L a m) (fun i => i=a) H) := by
  rw [survive,page_recursion w d h]
  apply equal
  intro t _
  rw [splitAt,draw]
  by_cases p : Peak R H t
  · rw [if_pos p]
    have e := card_drop w.roster p.1
    by_cases z : t=a
    · subst t
      rw [if_neg (fun l => l.2 rfl)]
      apply Eq.trans _ (zero (pages R A L (drop H a)))
      apply equal;intro f _
      rw [rankTime,Ideals.put,if_pos rfl,if_neg (by omega)]
    rw [if_pos ⟨p,z⟩]
    apply equal;intro f _
    rw [rankTime,Ideals.put,if_neg (Ne.symm z),rankTime]
    split <;> split <;> omega
  rw [if_neg p,if_neg (fun u => p u.1)]


theorem step_all (d : Below R H) (a : α) (m : Nat) :
    survive R A L a (m+1) H=tally A (draw R (survive R A L a m) (fun i => i=a) H) := by
  by_cases h : ∃ t, H t
  · exact step_h w d a h m
  have t : card A H=0 := by
    have b := card_eq A H
    have p : ∀ x, ¬H x := fun x v => h ⟨x,v⟩
    simp only [p,if_false,Finite.zero] at b
    omega
  refine Eq.trans (b:=0) ?_ ?_
  · apply Eq.trans _ (Finite.zero (pages R A L H))
    apply equal
    intro f hf
    have b := (((w.book d).lists _).mp hf).off a (fun v => h ⟨a,v⟩)
    rw [rankTime,t,b,if_neg (by omega)]
  rw [←Finite.zero A]
  apply equal
  intro i _
  exact (if_neg (fun t => h ⟨i,t.1.1⟩)).symm


theorem zero_all (d : Below R H) (a : α) :
    survive R A L a 0 H=number R A L H := by
  by_cases h : H a
  · exact survive_zero w d h
  have k : (↑(pages R A L H).length:Int)=tally (pages R A L H) (fun _ => 1) := by
    rw [const,Int.mul_one]
  rw [number,k]
  apply equal
  intro f hf
  have v := (((w.book d).lists _).mp hf).off a h
  rw [rankTime,v,if_pos (by omega)]

theorem fixed_tail (a : α) (m : Nat) :
    Stable R A (fun t => t=a) (number R A L) (survive R A L a m) := by
  induction m with
  | zero =>
    refine ⟨w.counter,fun d => by rw [zero_all w d];exact Int.le_of_lt (w.pos d),?_⟩
    intro U d b h _
    rw [zero_all w d,zero_all w (below_drop d h),Int.mul_comm]
    exact Int.le_refl _
  | succ m ih =>
    refine ⟨w.counter,?_,?_⟩
    · intro U d
      rw [step_all w d]
      exact ih.next_step.nnTime d
    intro U d b h t
    rw [step_all w d,step_all w (below_drop d h)]
    exact ih.future d b h t

theorem rank_floor (d : Below R H) (p : Peak R H a) (m : Nat) :
    number R A L H-↑m*number R A L (drop H a)≤survive R A L a m H := by
  let E := number R A L
  induction m generalizing H with
  | zero => rw [zero_all w d];simp
  | succ m ih =>
    let G := draw R (survive R A L a m) (fun t => t=a) H
    have z : tally A (Ideals.part E R H) ≤ tally A G+
        (E (drop H a)+↑m*tally A (Ideals.part E R (drop H a))) := by
      have i := pick w.roster.unique a (E (drop H a))
      rw [if_pos (w.roster.covers a)] at i
      rw [←i,←scale,←plus,←plus]
      apply Finite.mono
      intro b _
      by_cases k : b=a
      · subst b
        rw [active p,if_pos rfl,removed]
        simp [G,draw]
      rw [if_neg k,Int.zero_add]
      by_cases q : Peak R H b
      · rw [active q]
        have g := ih (below_drop d q) (retain p (Ne.symm k))
        rw [show G b=survive R A L a m (drop H b) from if_pos ⟨q,k⟩,
            active (retain q k),commute H a b]
        unfold E;omega
      rw [Ideals.part,if_neg q,show G b=0 from if_neg (fun z => q z.1),Int.zero_add]
      exact Int.mul_nonneg (Int.ofNat_nonneg _) (w.counter.nn (below_drop d p) _)
    have b := Int.mul_le_mul_of_nonneg_left (w.counter.budget (below_drop d p)) (Int.ofNat_nonneg m)
    have e : tally A (Ideals.part E R H)=E H := w.counter.last d ⟨a,p.1⟩
    rw [e] at z
    rw [step_all w d,Int.natCast_succ,Int.add_mul,Int.one_mul]
    unfold E G at *
    omega

#print axioms Insertion.Cuts.fixed_tail
#print axioms Insertion.Cuts.rank_floor
end
end Insertion.Cuts
