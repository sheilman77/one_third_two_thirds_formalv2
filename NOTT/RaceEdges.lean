import NOTT.RaceInterval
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

namespace Passage
variable {S : α → Prop} {F Z : Weight α}

theorem transfer (w : Roster A) (t : α) {f g : Weight α}
    (p : ∀ U, f U≠0 → U t ∧ f U=g (drop U t))
    (q : ∀ V, g V≠0 → ¬V t ∧ g V=f (put t V)) :
    tally (sets A) f=tally (sets A) g := by
  let B := sets A
  have d : B.Nodup := distinct w.unique
  have any : ∀ U, U∈B := fun _ => included (fun i _ => w.covers i)
  let a := fun U V => if V=drop U t then f U else 0
  let b := fun V U => if U=put t V then g V else 0
  have l : tally B f=tally B (fun U => tally B (a U)) := by
    apply equal;intro U _
    rw [show tally B (a U)=_ from pick d (drop U t) (f U),if_pos (any _)]
  have r : tally B g=tally B (fun V => tally B (b V)) := by
    apply equal;intro V _
    rw [show tally B (b V)=_ from pick d (put t V) (g V),if_pos (any _)]
  rw [l,r,swap]
  apply equal;intro V _
  apply equal;intro U _
  dsimp only [a,b]
  by_cases z : V=drop U t
  · subst V
    rw [if_pos rfl]
    by_cases e : U t
    · rw [drop_put e,if_pos rfl]
      by_cases k : f U=0
      · by_cases i : g (drop U t)=0
        · rw [k,i]
        have m := (q _ i).2
        rw [drop_put e] at m;exact m.symm
      exact (p U k).2
    rw [if_neg (fun (i : U=put t (drop U t)) => e (i.symm ▸ (show put t (drop U t) t from Or.inr rfl)))]
    exact Classical.byContradiction (fun i => e (p _ i).1)
  rw [if_neg z]
  by_cases u : U=put t V
  · subst U;rw [if_pos rfl]
    exact Eq.symm (Classical.byContradiction (fun i => z (put_drop (q _ i).1).symm))
  rw [if_neg u]

def term (R : α → α → Prop) (S : α → Prop) (x y : α) (F Z : Weight α) (U : α → Prop) :=
  if Valid R S x y U then F (gone S U)*Z U else 0

def integral (A : List α) (R : α → α → Prop) (S : α → Prop) (x y : α) (F Z : Weight α) :=
  tally (sets A) (term R S x y F Z)

def cont (R : α → α → Prop) (x y : α) (Z : Weight α) (U : α → Prop) :=
  draw R Z (fun i => i=x ∨ i=y) U

def incoming (R : α → α → Prop) (S : α → Prop) (x y : α) (F Z : Weight α)
    (U : α → Prop) (t : α) :=
  if Valid R S x y U then Z U * Ideals.part F (back R S) (gone S U) t else 0

theorem edges (ir : Strict R) (p : Start R S x y) (f : Weighting R A S F) (Z : Weight α) (t : α) :
    integral A R S x y F (fun U => cont R x y Z U t) =
    tally (sets A) (fun U => incoming R S x y F Z U t) := by
  apply transfer f.roster t
  · intro U e
    simp only [term,cont,draw] at *
    by_cases u : Valid R S x y U
    · rw [if_pos u] at e ⊢
      by_cases r : Peak R U t ∧ ¬(t=x ∨ t=y)
      · obtain ⟨v,k,b⟩ := u.forward r.1 r.2
        refine ⟨r.1.1,?_⟩
        rw [if_pos r,incoming,if_pos v,active k,b,Int.mul_comm]
      rw [if_neg r,Int.mul_zero] at e;contradiction
    rw [if_neg u] at e;contradiction
  intro V e
  unfold incoming at *
  by_cases v : Valid R S x y V
  · rw [if_pos v] at e ⊢
    by_cases k : Peak (back R S) (gone S V) t
    · obtain ⟨u,a,n⟩ := v.backward p.down ir k
      have b := (u.forward a n).2.2
      rw [put_drop k.1.2] at b
      refine ⟨k.1.2,?_⟩
      rw [active k,b,term,if_pos u,cont,draw,if_pos ⟨a,n⟩,put_drop k.1.2,Int.mul_comm]
    rw [Ideals.part,if_neg k,Int.mul_zero] at e;contradiction
  rw [if_neg v] at e;contradiction

#print axioms Insertion.Cuts.Passage.edges
end Passage
end
end Insertion.Cuts
