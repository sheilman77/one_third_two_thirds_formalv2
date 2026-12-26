import NOTT.TripleOpening
set_option backward.isDefEq.respectTransparency false
/- Translate the isolated code condition to order-theoretic facts.
   Human labels 1,2,3 are g 0,g 1,g 2. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

open Opening
variable (p : Profile R K L g)
include p

theorem triad (k : 3≤K) (h : Alone (digit R g) K) :
    Triad R (g 0) (g 1) (g 2) := by
  obtain ⟨⟨e,u,v⟩,q⟩ := h
  refine ⟨fun b => by have := inject p (by omega) (by omega) b;omega,
    fun b => by have := inject p (by omega) (by omega) b;omega,
    fun b => by have := inject p (by omega) (by omega) b;omega,
    (minimal_iff p).mp e,(minimal_iff p).mp u,?_,
    (alone_iff p (by omega) (by omega) (by decide)).mp v,?_⟩
  · intro x a
    obtain ⟨i,w,rfl⟩ := p.cover x
    have m := (minimal_iff p).mpr a
    by_cases b : 3≤i
    · have := q i b w;omega
    rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with rfl|rfl|rfl <;> first | simp | omega
  intro x a
  obtain ⟨i,w,rfl⟩ := p.cover x
  have r := increasing p (i:=0) (j:=i) (by omega) ((a _).mpr rfl)
  have t := (alone_iff p w (by omega) r).mpr a
  by_cases b : 3≤i
  · have := q i b w;omega
  rcases (show i=1 ∨ i=2 by omega) with rfl|rfl <;> first | rfl | omega

theorem forbid (w : World R A K L) (k : 3≤K) (h : Alone (digit R g) K) (x : α) :
    ¬Sole R (g 1) x :=
  ban w p (triad p k h)
    (p.hyp.orientation (p.sorted 0 1 (by decide) (by omega))).2.2
    (p.hyp.orientation (p.sorted 1 2 (by decide) (by omega))).2.2 x

theorem middle (h : Alone (digit R g) K) (l : 3≤i) (u : i<K) :
    R (g 1) (g i) ∨ R (g 2) (g i) := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    have b := triad p (by omega) h
    have other : ∃ j, j<i ∧ 1≤j ∧ R (g j) (g i) := by
      apply Classical.byContradiction
      intro no
      have uni : ∀ x, R x (g i) → x=g 0 := by
        intro x v
        obtain ⟨j,d,rfl⟩ := p.cover x
        by_cases e : j=0
        · rw [e]
        exact False.elim (no ⟨j,increasing p d v,by omega,v⟩)
      by_cases s : R (g 0) (g i)
      · have a := b.only (g i) (fun x => ⟨uni x,fun e => e.symm ▸ s⟩)
        have := inject p u (by omega) a;omega
      have a := b.every (g i) (fun x v => s ((uni x v) ▸ v))
      rcases a with e|e <;> have := inject p u (by omega) e <;> omega
    obtain ⟨j,d,c,v⟩ := other
    by_cases f : 3≤j
    · exact (ih j d f (by omega)).imp (fun a => p.hyp.strict.trans a v)
        (fun a => p.hyp.strict.trans a v)
    rcases (show j=1 ∨ j=2 by omega) with rfl|rfl
    · exact Or.inl v
    exact Or.inr v

theorem base (w : World R A K L) (h : Alone (digit R g) K) (l : 3≤i) (u : i<K) :
    R (g 0) (g i) := by
  induction i using Nat.strongRecOn with
  | ind i ih =>
    have b := triad p (by omega) h
    have f := (b.child (g 0)).mpr rfl
    apply Classical.byContradiction
    intro no
    have d : R (g 1) (g i) :=
      (middle p h l u).resolve_right (fun v => no (p.hyp.strict.trans f v))
    apply forbid p w (by omega) h (g i)
    intro x
    refine ⟨?_, fun e => e.symm ▸ d⟩
    intro v
    obtain ⟨j,a,rfl⟩ := p.cover x
    by_cases e : 3≤j
    · exact False.elim (no (p.hyp.strict.trans (ih j (increasing p a v) e a) v))
    rcases (show j=0 ∨ j=1 ∨ j=2 by omega) with rfl|rfl|rfl
    · exact False.elim (no v)
    · rfl
    exact False.elim (no (p.hyp.strict.trans f v))

omit p in
theorem nonempty_and {a b i : Nat} (v : a.testBit i=true) (t : b.testBit i=true) :
    a &&& b ≠ 0 := by
  intro e
  have h := congrArg (fun n : Nat => n.testBit i) e
  simp [v,t] at h

theorem no_two (w : World R A K L) : NoTwo (digit R g) K := by
  intro h i l u
  have e := (digit_bit (i:=i) (j:=0)).mpr ⟨by omega,base p w h l u⟩
  have m : digit R g i &&& 6 ≠ 0 := by
    rcases middle p h l u with a|a
    · exact nonempty_and ((digit_bit (j:=1)).mpr ⟨by omega,a⟩) (by decide)
    exact nonempty_and ((digit_bit (j:=2)).mpr ⟨by omega,a⟩) (by decide)
  have q : digit R g i &&& 1 ≠ 0 := nonempty_and e (by decide)
  unfold allowed
  rw [if_pos rfl,Bool.and_eq_true]
  exact ⟨bne_iff_ne.mpr q,bne_iff_ne.mpr m⟩

#print axioms Insertion.Tree.no_two
end
end Insertion.Tree
