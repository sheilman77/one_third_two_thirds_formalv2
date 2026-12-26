import NOTT.RankSurvival
import NOTT.RunMask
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

def back (R : α → α → Prop) (S : α → Prop) := fun i j => S i ∧ S j ∧ R j i
def gone (S U : α → Prop) := fun i => S i ∧ ¬U i

structure Valid (R : α → α → Prop) (S : α → Prop) (x y : α) (U : α → Prop) : Prop where
  down : Below R U
  sub : Ideals.Sub U S
  left : U x
  right : U y

structure Start (R : α → α → Prop) (S : α → Prop) (x y : α) : Prop where
  down : Below R S
  px : Peak R S x
  py : Peak R S y
  ne : x≠y

structure Weighting (R : α → α → Prop) (A : List α) (S : α → Prop) (F : Weight α) : Prop
    extends Counter (back R S) A F where
  top : F (gone S S)=1

theorem weights (w : World R A K L) (S : α → Prop) : ∃ F, Weighting R A S F := by
  have h : Strict (back R S) :=
    ⟨fun i p => w.strict.irrefl _ p.2.2,
      fun p q => ⟨p.1,q.2.1,w.strict.trans q.2.2 p.2.2⟩⟩
  obtain ⟨M,d,_⟩ := Rank.enumerate A w.roster h
  have v : World (back R S) A A.length M := ⟨h,w.roster,rfl,d⟩
  exact ⟨_,v.counter,Rows.empty_number v (fun ⟨_,t⟩ => t.2 t.1)⟩

theorem Start.root (p : Start R S x y) : Valid R S x y S :=
  ⟨p.down,fun _ a => a,p.px.1,p.py.1⟩

namespace Valid
variable (h : Valid R S x y U)
include h

theorem lower (v : Valid R S x y V) : Valid R S x y (meet U V) :=
  ⟨down_meet h.down v.down,fun _ s => h.sub _ s.1,⟨h.left,v.left⟩,⟨h.right,v.right⟩⟩

theorem upper (v : Valid R S x y V) : Valid R S x y (join U V) :=
  ⟨down_join h.down v.down,fun _ s => s.elim (h.sub _) (v.sub _),Or.inl h.left,Or.inl h.right⟩

theorem front : Below (back R S) (gone S U) :=
  fun i j z r => ⟨r.1,fun e => z.2 (h.down _ _ e r.2.2)⟩

theorem peak (p : Peak R S y) : Peak R U y :=
  ⟨h.right,fun _ e => p.2 _ (h.sub _ e)⟩

theorem forward (p : Peak R U t) (n : ¬(t=x ∨ t=y)) :
    Valid R S x y (drop U t) ∧ Peak (back R S) (gone S (drop U t)) t ∧
    drop (gone S (drop U t)) t=gone S U := by
  refine ⟨⟨below_drop h.down p,fun _ u => h.sub _ u.1,
      ⟨h.left,fun e => n (Or.inl e.symm)⟩,⟨h.right,fun e => n (Or.inr e.symm)⟩⟩,
    ⟨⟨h.sub _ p.1,fun u => u.2 rfl⟩,?_⟩,?_⟩
  · intro i b r
    exact b.2 ⟨h.down i _ p.1 r.2.2,fun e => by subst i;exact p.2 t p.1 r.2.2⟩
  funext i;apply propext
  exact ⟨fun a => ⟨a.1.1,fun u => a.1.2 ⟨u,a.2⟩⟩,
    fun a => ⟨⟨a.1,fun u => a.2 u.1⟩,fun e => a.2 (e.symm ▸ p.1)⟩⟩

theorem backward (d : Below R S) (ir : Strict R) (p : Peak (back R S) (gone S U) t) :
    Valid R S x y (put t U) ∧ Peak R (put t U) t ∧ ¬(t=x ∨ t=y) := by
  refine ⟨⟨?_,?_,Or.inl h.left,Or.inl h.right⟩,⟨Or.inr rfl,?_⟩,?_⟩
  · intro i j v r
    rcases v with q|rfl
    · exact Or.inl (h.down _ _ q r)
    have e := d _ _ p.1.1 r
    exact Or.inl (Classical.byContradiction (fun a => p.2 i ⟨e,a⟩ ⟨p.1.1,e,r⟩))
  · rintro i (u|rfl)
    · exact h.sub i u
    exact p.1.1
  · rintro i (u|rfl) r
    · exact p.1.2 (h.down _ _ u r)
    exact ir.irrefl _ r
  rintro (rfl|rfl)
  · exact p.1.2 h.left
  exact p.1.2 h.right

theorem front_cross (v : Valid R S x y V) (f : Weighting R A S F) :
    F (gone S U)*F (gone S V)≤F (gone S (meet U V))*F (gone S (join U V)) := by
  have l : meet (gone S U) (gone S V)=gone S (join U V) := by
    funext i;apply propext
    exact ⟨fun a => ⟨a.1.1,fun b => b.elim a.1.2 a.2.2⟩,
      fun a => ⟨⟨a.1,fun b => a.2 (Or.inl b)⟩,⟨a.1,fun b => a.2 (Or.inr b)⟩⟩⟩
  have r : join (gone S U) (gone S V)=gone S (meet U V) := by
    funext i;apply propext
    constructor
    · rintro (a|a)
      · exact ⟨a.1,fun b => a.2 b.1⟩
      exact ⟨a.1,fun b => a.2 b.2⟩
    intro a
    by_cases c : U i
    · exact Or.inr ⟨a.1,fun b => a.2 ⟨c,b⟩⟩
    exact Or.inl ⟨a.1,c⟩
  rw [Int.mul_comm (F (gone S (meet U V))),←l,←r]
  exact lattice f.toCounter h.front v.front

end Valid
#print axioms Insertion.Cuts.Passage.weights
#print axioms Insertion.Cuts.Passage.Valid.front_cross
end Passage
end
end Insertion.Cuts
