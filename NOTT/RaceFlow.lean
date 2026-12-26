import NOTT.RaceEdges
set_option backward.isDefEq.respectTransparency false

/- Sum over residual ideals while both contestants remain. The prefix
   multiplicity counts all paths reaching a state. Each path cancels
   with its incoming edge, except the empty path. -/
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

namespace Passage
variable {S : α → Prop} {F Z : Weight α}

theorem lift {H' : Weight α} (F : Weight α) (h : ∀ U, Valid R S x y U → Z U=H' U) (A : List α) :
    integral A R S x y F Z=integral A R S x y F H' := by
  apply equal;intro U _
  unfold term
  split
  · rename_i u;rw [h U u]
  rfl

theorem split_sum (A : List α) (R : α → α → Prop) (S : α → Prop) (x y : α) (F Z T : Weight α) :
    integral A R S x y F (fun U => Z U + T U)=integral A R S x y F Z+integral A R S x y F T := by
  rw [integral,integral,integral,←plus]
  apply equal;intro U _
  unfold term;split
  · rw [Int.mul_add]
  omega

theorem contributes (f : Weighting R A S F) (Z : Weight α) (x y : α) (U : α → Prop) :
    tally A (incoming R S x y F Z U) =
    term R S x y F Z U - (if U=S then term R S x y F Z U else 0) := by
  unfold incoming
  by_cases v : Valid R S x y U
  · simp only [term,if_pos v,scale]
    by_cases h : U=S
    · subst U
      have b : tally A (Ideals.part F (back R S) (gone S S))=0 := by
        apply Eq.trans _ (zero A);apply equal;intro i _
        exact if_neg (fun k => k.1.2 k.1.1)
      rw [b,Int.mul_zero,if_pos rfl,Int.sub_self]
    have k : ∃ t, gone S U t := by
      apply Classical.byContradiction
      intro c
      exact h (funext (fun i => propext ⟨v.sub i,
        fun s => Classical.byContradiction (fun t => c ⟨i,s,t⟩)⟩))
    rw [f.last v.front k,if_neg h,Int.sub_zero,Int.mul_comm]
  simp [term,v,Finite.zero]

def advance (A : List α) (R : α → α → Prop) (x y : α) (Z : Weight α) :=
  fun U => tally A (cont R x y Z U)

theorem flow (ir : Strict R) (p : Start R S x y) (f : Weighting R A S F) (Z : Weight α) :
    integral A R S x y F (advance A R x y Z)=integral A R S x y F Z-Z S := by
  let I := term R S x y F Z
  have l : integral A R S x y F (advance A R x y Z)=
      tally (sets A) (fun U => tally A (fun i => term R S x y F (fun V => cont R x y Z V i) U)) := by
    apply equal;intro U _
    by_cases v : Valid R S x y U
    · simp only [term,if_pos v,advance,scale]
    simp only [term,if_neg v,Finite.zero]
  have e : tally A (fun i => integral A R S x y F (fun V => cont R x y Z V i)) =
      tally A (fun i => tally (sets A) (fun U => incoming R S x y F Z U i)) :=
    equal (fun i _ => edges ir p f Z i)
  unfold integral at e
  rw [l,swap,e,swap]
  have root := pick (distinct f.roster.unique) S (Z S)
  rw [if_pos (included (fun i _ => f.roster.covers i))] at root
  change _=tally (sets A) I-Z S
  rw [←root,←minus]
  apply equal;intro U _
  rw [contributes f]
  by_cases h : U=S
  · subst U;simp only [I,if_pos rfl,term,if_pos p.root,f.top,Int.one_mul]
  simp only [I,if_neg h]

theorem integrate_step (ir : Strict R) (p : Start R S x y) (f : Weighting R A S F)
    (Z T : Weight α) (r : ∀ U, Valid R S x y U → Z U=T U+advance A R x y Z U) :
    Z S=integral A R S x y F T := by
  have l := lift (Z:=Z) (H':=fun U => T U+advance A R x y Z U) F r A
  rw [split_sum,flow ir p f] at l
  omega

theorem lower_root (p : Start R S x y) (f : Weighting R A S F)
    (Z : Weight α) (r : ∀ U, Valid R S x y U → 0≤Z U) :
    Z S≤integral A R S x y F Z := by
  have root := pick (distinct f.roster.unique) S (Z S)
  rw [if_pos (included (fun i _ => f.roster.covers i))] at root
  rw [←root]
  apply Finite.mono;intro U _
  by_cases h : U=S
  · subst U;rw [if_pos rfl,term,if_pos p.root,f.top,Int.one_mul]
    exact Int.le_refl _
  rw [if_neg h,term]
  split
  · rename_i u;exact Int.mul_nonneg (Int.le_of_lt (f.pos u.front)) (r U u)
  omega

#print axioms Insertion.Cuts.Passage.flow
#print axioms Insertion.Cuts.Passage.integrate_step
end Passage
end
end Insertion.Cuts
