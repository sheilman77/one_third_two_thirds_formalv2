import NOTT.CutPages
set_option backward.isDefEq.respectTransparency false

/- Change variables in a sum over full linear extensions. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)
abbrev Trial (α : Type) := (α → Int) → Int


def selected (x y : α) (D : α → Prop) (f : α → Int) :=
  f x < f y ∧ Ideals.Sub D (past x f)

def collect (L : List (α → Int)) (x y : α) (D : α → Prop) (h : Trial α) :=
  tally L (fun f => if selected x y D f then h f else 0)

theorem chosen {f : α → Int} (d : Listing R (↑K) f) (ne : x≠y) :
    selected x y D f ↔ Cut R x y D (past x f) := by
  have n : f x≠f y := fun z => ne (d.unique z)
  constructor
  · intro a
    exact ⟨fun _ _ v r => Int.lt_trans (d.respects r) v,Int.lt_irrefl _,
      fun _ r => d.respects r,Int.not_lt.mpr (Int.le_of_lt a.1),a.2⟩
  intro c
  have v : ¬ f y < f x := c.later
  exact ⟨by omega,c.extra⟩

variable (w : World R A K L)
include w
theorem regroup (ne : x≠y) (D : α → Prop) (h : Trial α) :
    collect L x y D h =
    tally (sets A) (fun U => if Cut R x y D U then
      tally L (fun f => if past x f=U then h f else 0) else 0) := by
  let g := fun U f => if Cut R x y D U then (if past x f=U then h f else 0) else 0
  have z : ∀ U, (if Cut R x y D U then
      tally L (fun f => if past x f=U then h f else 0) else 0) = tally L (g U) := by
    intro U
    by_cases p : Cut R x y D U <;> simp [g,p,Finite.zero]
  simp only [z]
  rw [swap _ _ g]
  apply equal
  intro f v
  have s : past x f ∈ sets A := included (fun i _ => w.roster.covers i)
  have id : (fun U => g U f) = (fun U =>
      if U=past x f then (if selected x y D f then h f else 0) else 0) := by
    funext U
    by_cases t : U=past x f
    · subst U
      simp [g,chosen ((w.lists.exactList _).mp v) ne]
    simp [g,t,Ne.symm t]
  rw [id,pick (distinct w.roster.unique),if_pos s]

theorem count_cut (c : Cut R x y D U) (h : Trial α) :
    tally L (fun f => if past x f=U then h f else 0) =
    tally (pages R A L U) (fun p =>
      tally (pages (rev R) A (dual K L) (after x U)) (fun q => h (glue A K x U p q))) := by
  obtain ⟨B,d,_,e⟩ := Ideals.select L (fun f => past x f=U)
  rw [Finite.slice (past x) U h w.lists.unique d e]
  have left := w.book c.ideal
  have right := w.dual_world.book c.residual
  apply Ordinal.pairs left.unique right.unique d (glue A K x U)
  · intro p hp q hq u hu v hv t
    have g := recover (K:=K) c.pivot ((left.lists _).mp hp) ((right.lists _).mp hq)
    have z := recover (K:=K) c.pivot ((left.lists _).mp hu) ((right.lists _).mp hv)
    rw [t] at g
    exact ⟨g.1.symm.trans z.1,g.2.symm.trans z.2⟩
  intro f
  rw [e,w.lists.exactList]
  constructor
  · rintro ⟨l,a⟩
    obtain ⟨p,q,t⟩ := cut_pages w.roster w.size l a
    exact ⟨_,(left.lists _).mpr p,_,(right.lists _).mpr q,t⟩
  rintro ⟨p,i,q,j,rfl⟩
  exact combine_pages w.roster w.size c ((left.lists _).mp i) ((right.lists _).mp j)

theorem separate (ne : x≠y) (D : α → Prop)
    (h : Trial α) (l r : (α → Prop) → Trial α)
    (factor : ∀ U, Cut R x y D U → ∀ p, Word R A U p →
        ∀ q, Word (rev R) A (after x U) q →
        h (glue A K x U p q)=l U p*r (after x U) q) :
    collect L x y D h=sum A R x y D
      (fun U => tally (pages R A L U) (l U))
      (fun V => tally (pages (rev R) A (dual K L) V) (r V)) := by
  rw [regroup w ne]
  apply equal
  intro U _
  by_cases c : Cut R x y D U
  · rw [if_pos c,mass,if_pos c,count_cut w c,Int.mul_comm,←scale]
    apply equal
    intro p hp
    rw [Int.mul_comm,←scale]
    apply equal
    intro q hq
    exact factor U c p (((w.book c.ideal).lists _).mp hp)
      q (((w.dual_world.book c.residual).lists _).mp hq)
  rw [if_neg c,mass,if_neg c]

#print axioms Insertion.Cuts.separate
end
end Insertion.Cuts
