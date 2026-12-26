import NOTT.Advance
import NOTT.PadTop
import NOTT.Proposition
set_option backward.isDefEq.respectTransparency false
/- From a sorted profile to the actual word of predecessor masks. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

def digit (R : α → α → Prop) (g : Nat → α) (i : Nat) :=
  mask (fun j => R (g j) (g i)) i

def named (g : Nat → α) (n : Nat) (x : α) := ∃ i, i<n ∧ g i=x

theorem digit_zero (R : α → α → Prop) (g : Nat → α) : digit R g 0=0 := rfl

theorem digit_bit : (digit R g i).testBit j=true ↔ j<i ∧ R (g j) (g i) :=
  bit _ _ _

theorem coherent (o : Strict R) (g : Nat → α) (K : Nat) : Coherent (digit R g) K := by
  refine ⟨fun i => mask_lt _ _,?_⟩
  intro n _ i hi v j u
  exact digit_bit.mpr ⟨Nat.lt_trans (digit_bit.mp u).1 hi,
    o.trans (digit_bit.mp u).2 (digit_bit.mp v).2⟩

variable (p : Profile R K L g)
include p

theorem inject (u : i<K) (v : j<K) (e : g i=g j) : i=j := by
  by_cases h : i<j
  · have := p.sorted i j h v
    rw [e] at this;omega
  by_cases h : j<i
  · have := p.sorted j i h u
    rw [e] at this;omega
  omega

theorem increasing (u : i<K) (v : R (g i) (g j)) : i<j := by
  by_cases h : j<i
  · have := p.sorted j i h u
    have := p.hyp.respects v
    omega
  by_cases q : i=j
  · subst j;exact False.elim (p.hyp.strict.irrefl _ v)
  omega

theorem downward (_h : n≤K) : Below R (named g n) := by
  rintro a _ ⟨j,l,rfl⟩ v
  obtain ⟨i,u,rfl⟩ := p.cover a
  exact ⟨i,Nat.lt_trans (increasing p u v) l,rfl⟩

theorem named_iff (h : n≤K) (v : i<K) : named g n (g i) ↔ i<n := by
  refine ⟨?_, fun t => ⟨i,t,rfl⟩⟩
  rintro ⟨j,u,e⟩
  rwa [←inject p (by omega) v e]

theorem minimal_iff : digit R g i=0 ↔ ∀ x, ¬ R x (g i) := by
  rw [digit,zero_code]
  constructor
  · intro e x v
    obtain ⟨j,u,rfl⟩ := p.cover x
    exact e j (increasing p u v) v
  exact fun f j _ => f _

theorem alone_iff (v : i<K) (t : 0<K) (h : 0<i) :
    digit R g i=1 ↔ ∀ x, R x (g i) ↔ x=g 0 := by
  constructor
  · intro e x
    obtain ⟨j,u,rfl⟩ := p.cover x
    have w : (g j=g 0) ↔ j=0 := ⟨inject p u t,fun d => congrArg g d⟩
    have b : R (g j) (g i) ↔ (digit R g i).testBit j=true :=
      ⟨fun v => digit_bit.mpr ⟨increasing p u v,v⟩,fun v => (digit_bit.mp v).2⟩
    rw [b,w,e,Nat.testBit_one_eq_true_iff_self_eq_zero]
  intro f
  apply ext
  intro j
  rw [Nat.testBit_one_eq_true_iff_self_eq_zero,digit_bit,f]
  exact ⟨fun z => by
      by_cases q : j=0
      · exact q
      have := (p.hyp.orientation (p.sorted 0 j (by omega)
        (by have a := z.1; omega))).1
      exact False.elim (this z.2.symm),
    by rintro rfl;exact ⟨h,rfl⟩⟩

theorem more_minima (d : Ordinal.Reduced R) : Valid (digit R g) K 1 0 := by
  apply Valid.zero
  apply Classical.byContradiction
  intro no
  have first : ∀ j, j<K → 0<j → R (g 0) (g j) := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      intro u l
      have a : ¬ ∀ x, ¬ R x (g j) := fun w => no ⟨j,l,u,(minimal_iff p).mpr w⟩
      obtain ⟨x,q⟩ := Classical.not_forall.mp a
      obtain ⟨i,v,rfl⟩ := p.cover x
      have h := Classical.not_not.mp q
      by_cases e : i=0
      · rwa [←e]
      exact p.hyp.strict.trans (ih _ (increasing p v h) v (by omega)) h
  apply d.2 (fun x => x=g 0) (Or.inl ⟨g 0,fun _ => Iff.rfl⟩)
  rintro _ x rfl z
  obtain ⟨i,v,rfl⟩ := p.cover x
  exact first i v (Nat.pos_of_ne_zero (fun s => z (congrArg g s)))

#print axioms Insertion.Tree.more_minima
end
end Insertion.Tree
