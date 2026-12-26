import NOTT.RaceLower
set_option backward.isDefEq.respectTransparency false
/- Both competitors require a. If a is delayed, their contest after
   a still has the same lower bound. Keep the immediate-a contribution
   exact, since it will pay for one additional family of starts. -/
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

theorem delayed (e : Below (rev R) H) (p : Available R H a) (px : R a x)
    (py : R a y) (n : x≠y) (v : Available R (drop H a) x) {C D : Int}
    (d : 0≤D) (g : C*remaining R A K L (drop H a)≤D*remaining R A K L (drop (drop H a) x)) :
    let E := remaining R A K L
    let F := race R A K L x y
    C*(E H-E (drop H a))+D*F (drop H a)≤D*F H := by
  let E := remaining R A K L
  let F := race R A K L x y
  have q : ∀ k (U : α → Prop), card A U=k → Below (rev R) U → Ideals.Sub U H → U a →
      C*(E U-E (drop U a))+D*F (drop U a)≤D*F U ∧ C*E U≤D*F U := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro U sz r m u
      have au : Available R U a := ⟨u,fun t h => p.2 t (m _ h)⟩
      have ux : U x := r x a u px
      have uy : U y := r y a u py
      have ax : a≠x := fun z => w.strict.irrefl _ (z ▸ px)
      have ay : a≠y := fun z => w.strict.irrefl _ (z ▸ py)
      have z : C*E U+D*F (drop U a)≤D*F U+C*E (drop U a) := by
        have l : E U=tally A (Ideals.part E (rev R) U) :=
          (w.dual_world.counter.last r ⟨a,u⟩).symm
        have t : ∀ b, b=tally A (fun j => if j=a then b else 0) := by
          intro b;rw [pick w.roster.unique,if_pos (w.roster.covers a)]
        rw [l,show F U=tally A (runPart R A K L x y U) from race_step w r ux uy n,
          t (D*F (drop U a)),t (C*E (drop U a)),←scale,←scale,←plus,←plus]
        apply Finite.mono
        intro j _
        by_cases b : j=a
        · subst j
          rw [if_pos rfl,if_pos rfl,active (show Peak (rev R) U a from au),
            runPart,if_pos au,if_neg ax,if_neg ay]
          rw [Int.add_comm];exact Int.le_refl _
        rw [if_neg b,if_neg b,Int.add_zero,Int.add_zero,runPart]
        by_cases i : Available R U j
        · have jx : j≠x := fun h => i.2 a u (h.symm ▸ px)
          have jy : j≠y := fun h => i.2 a u (h.symm ▸ py)
          rw [if_pos i,if_neg jx,if_neg jy,active (show Peak (rev R) U j from i)]
          exact (ih (card A (drop U j)) (by have := card_drop w.roster i.1;omega) _
            rfl (Opening.above r i) (fun t h => m t h.1) ⟨u,Ne.symm b⟩).2
        rw [if_neg i,Ideals.part,if_neg (show ¬ Peak (rev R) U j from i)]
        simp
      have r1 := Opening.above r au
      have sub : Ideals.Sub (drop U a) (drop H a) := fun t h => ⟨m t h.1,h.2⟩
      have x1 : Available R (drop U a) x := ⟨⟨ux,Ne.symm ax⟩,fun t h => v.2 t (sub t h)⟩
      have z1 : C*E (drop U a)≤D*F (drop U a) := Int.le_trans
        (Opening.increasing_floor w (Opening.above e p) r1 sub x1.1 v d g)
        (Int.mul_le_mul_of_nonneg_left (race_first w r1 x1 ⟨uy,Ne.symm ay⟩ n) d)
      rw [Int.mul_sub]
      omega
  exact (q _ H rfl e (fun _ b => b) p.1).1

#print axioms Insertion.Cuts.delayed
end
end Insertion.Cuts
