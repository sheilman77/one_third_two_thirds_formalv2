import NOTT.DelayedChoice
set_option backward.isDefEq.respectTransparency false
/- Other possibilities after 2 persist after 21, and are disjoint
   from the two newly available children. -/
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

theorem alternatives (e : Below (rev R) H) (p : Available R H a) (px : R a x)
    (py : R a y) (n : x≠y) (v : Available R (drop H a) x) (u : Available R (drop H a) y) :
    let E := remaining R A K L
    E H*(E (drop (drop H a) x)+E (drop (drop H a) y))≤E (drop H a)*E (drop H a) := by
  let E := remaining R A K L
  let S := drop H a
  have g := Opening.above e p
  have i : ∀ b m, m=tally A (fun j => if j=b then m else 0) := by
    intro b m;rw [pick w.roster.unique,if_pos (w.roster.covers b)]
  have h : E S*tally A (Ideals.part E (rev R) H)+
      (E H*E (drop S x)+E H*E (drop S y))≤
      E H*tally A (Ideals.part E (rev R) S)+E S*E S := by
    rw [i x (E H*E (drop S x)),i y (E H*E (drop S y)),i a (E S*E S),
        ←scale,←scale,←plus,←plus,←plus]
    apply Finite.mono
    intro t _
    have ta : a≠x := fun l => w.strict.irrefl _ (l ▸ px)
    have tb : a≠y := fun l => w.strict.irrefl _ (l ▸ py)
    by_cases l : t=a
    · subst t
      rw [if_neg ta,if_neg tb,if_pos rfl,active (show Peak (rev R) H a from p),
        show Ideals.part E (rev R) S a=0 from removed _ _ _ _]
      simp [S]
    rw [if_neg l,Int.add_zero]
    by_cases b : t=x
    · subst t
      rw [if_pos rfl,if_neg n,active (show Peak (rev R) S x from v),
        Ideals.part,if_neg (fun z => z.2 _ p.1 px)]
      simp
    rw [if_neg b,Int.zero_add]
    by_cases r : t=y
    · subst t
      rw [if_pos rfl,active (show Peak (rev R) S y from u),
        Ideals.part,if_neg (fun z => z.2 _ p.1 py)]
      simp
    rw [if_neg r,Int.add_zero]
    by_cases t1 : H t
    · exact w.dual_world.counter.monotone e g (fun _ q => q.1) (show S t from ⟨t1,l⟩)
    rw [absent t1,absent (show ¬S t from fun z => t1 z.1)]
    simp
  have l : tally A (Ideals.part E (rev R) H)=E H :=
    w.dual_world.counter.last e ⟨_,p.1⟩
  have q : tally A (Ideals.part E (rev R) S)=E S :=
    w.dual_world.counter.last g ⟨_,v.1⟩
  rw [l,q,Int.mul_comm (E S) (E H)] at h
  change E H*(E (drop S x)+E (drop S y))≤E S*E S
  rw [Int.mul_add];omega

theorem race_open (e : Below (rev R) H) (p : Available R H a) (q : Available R H b)
    (z : a≠b) (hx : H x) (hy : H y) (n : x≠y)
    (ax : a≠x) (ay : a≠y) (bx : b≠x) (by0 : b≠y) :
    race R A K L x y (drop H a)+race R A K L x y (drop H b)≤race R A K L x y H := by
  rw [race_step w e hx hy n]
  have i : ∀ a m, m=tally A (fun j => if j=a then m else 0) := by
    intro a m;rw [pick w.roster.unique,if_pos (w.roster.covers a)]
  rw [i a (race _ _ _ _ _ _ _),i b (race _ _ _ _ _ _ (drop H b)),←plus]
  apply Finite.mono
  intro j _
  by_cases o : j=a
  · subst j
    rw [if_pos rfl,if_neg z,runPart,if_pos p,if_neg ax,if_neg ay,Int.add_zero]
    exact Int.le_refl _
  rw [if_neg o,Int.zero_add]
  by_cases k : j=b
  · subst j
    rw [if_pos rfl,runPart,if_pos q,if_neg bx,if_neg by0]
    exact Int.le_refl _
  rw [if_neg k]
  exact run_nn _ _ _ _ _ _ _ _

theorem race_skip (e : Below (rev R) H) (p : Available R H a)
    (hx : H x) (hy : H y) (n : x≠y) (ax : a≠x) (ay : a≠y) :
    race R A K L x y (drop H a)≤race R A K L x y H := by
  rw [race_step w e hx hy n]
  have i := pick w.roster.unique a (race R A K L x y (drop H a))
  rw [if_pos (w.roster.covers a)] at i
  rw [←i]
  apply Finite.mono
  intro j _
  by_cases o : j=a
  · subst j
    rw [if_pos rfl,runPart,if_pos p,if_neg ax,if_neg ay]
    exact Int.le_refl _
  rw [if_neg o]
  exact run_nn _ _ _ _ _ _ _ _

#print axioms Insertion.Cuts.alternatives
#print axioms Insertion.Cuts.race_open
end
end Insertion.Cuts
