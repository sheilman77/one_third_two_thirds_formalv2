import NOTT.WingDelay
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

namespace Scene
variable (s : Scene d r)

def Flat (i : Nat) := ∀ x, s.R x (s.g i) → x=s.g 0 ∨ x=s.g 1 ∨ x=s.g 2

def Prior (t : Nat) (i : Nat) := 3≤t ∧ s.R (s.g t) (s.g i) ∧ t<i

theorem no_prior (_w : i<s.K) (a : ∀ t, ¬s.Prior t i) : s.Flat i := by
  intro x h
  obtain ⟨t,u,rfl⟩ := s.prof.cover x
  have l : t<3 := Nat.lt_of_not_ge (fun b => a t ⟨b,h,Tree.increasing s.prof u h⟩)
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with rfl|rfl|rfl <;> simp

theorem contains (a : s.Flat i) (b : s.High j) :
    Ideals.Sub (preds s.R (s.g i)) (preds s.R (s.g j)) := by
  intro t h
  rcases a _ h with rfl|rfl|rfl
  · exact b.1
  · exact b.2.1
  exact b.2.2

theorem flat_wing (v : r=7) (l : 3≤i) (w : i<s.K)
    (a : s.Flat i) (b : ¬Wing (s.digitAt i)) : s.High i := by
  have t := s.outside_three l w
  have m := s.root_one v l w
  apply Classical.byContradiction;intro n
  apply b
  rcases s.root_two v l w with e|e
  · apply Or.inl
    apply s.live_wing (k:=1) v l w (Or.inl rfl)
    refine ⟨t.1,?_⟩
    intro x g h
    rcases a _ h with rfl|rfl|rfl
    · exact g.1.2 rfl
    · exact g.2 rfl
    exact n ⟨m,e,h⟩
  apply Or.inr
  apply s.live_wing (k:=2) v l w (Or.inr rfl)
  refine ⟨⟨t.1.1,t.2⟩,?_⟩
  intro x g h
  rcases a _ h with rfl|rfl|rfl
  · exact g.1.2 rfl
  · exact n ⟨m,h,e⟩
  exact g.2 rfl

theorem high_bit (w : i<s.K) (a : s.High i) (f : s.Flat i) : s.digitAt i=7 := by
  apply Tree.ext
  intro t
  rw [digit_bit]
  constructor
  · intro e
    have g : t<s.K := by omega
    have q := s.plenty
    rcases f _ e.2 with u|u|u
    · rw [Tree.inject s.prof g (by change 0<s.K;omega) u];decide
    · rw [Tree.inject s.prof g (by change 1<s.K;omega) u];decide
    rw [Tree.inject s.prof g (by change 2<s.K;omega) u];decide
  intro b
  have q : t<3 := small_index (by decide : 7<2^3) b
  have y := s.plenty
  have u : s.R (s.g t) (s.g i) := by
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with rfl|rfl|rfl
    · exact a.1
    · exact a.2.1
    exact a.2.2
  exact ⟨Tree.increasing s.prof (by change t<s.K;omega) u,u⟩

variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem flat : s.Flat j := by
  have a := p.side
  exact s.small_three (by unfold Wing at a;omega)

theorem above3 (q : NoSides d) (l : 3≤i) (u : i<j) : s.High i := by
  have w := p.in_range
  have sz := p.size
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases h : ∃ z, s.Prior z i
    · obtain ⟨t,a,b,c⟩ := h
      have z := ih t c a (by omega)
      exact ⟨s.world.strict.trans z.1 b,s.world.strict.trans z.2.1 b,s.world.strict.trans z.2.2 b⟩
    apply s.flat_wing p.mode l (by omega) (s.no_prior (by omega) (fun t g => h ⟨t,g⟩))
    intro f
    by_cases b : 9≤i
    · exact p.first _ b u f
    have y : i<d.length := by omega
    rcases f with a|a
    · exact q.1 i l y ((s.letter y).trans a)
    exact q.2 i l y ((s.letter y).trans a)

theorem nested (q : NoSides d) : s.missed (j-1) j=0 := by
  have := p.low
  exact s.no_missed (s.contains p.flat (p.above3 q (by omega) (by omega)))

theorem counts (q : NoSides d) (a : s.Prior i (j-1)) :
    Cuts.eligible s.R (s.g (j-1)) (s.g j) (s.g i) :=
  ⟨a.2.1,s.contains p.flat (p.above3 q a.1 (Nat.lt_trans a.2.2 (by have := p.low;omega)))⟩

theorem two (q : NoSides d) (a : s.Prior i (j-1)) (b : s.Prior k (j-1)) (n : i≠k) :
    2≤s.block (j-1) j := by
  have g := p.in_range
  have a1 := a.2.2
  have b1 := b.2.2
  have e : s.g i≠s.g k := fun z => n (Tree.inject s.prof (by change i<s.K;omega)
    (by change k<s.K;omega) z)
  have v := p.counts q a
  have w := p.counts q b
  have y := card_drop s.roster (show drop (Cuts.eligible s.R (s.g (j-1)) (s.g j)) (s.g i) (s.g k)
    from ⟨w,Ne.symm e⟩)
  have := card_drop s.roster v
  unfold block;omega

#print axioms Insertion.Rows.Scene.Delayed.two
end Delayed
end Scene
end
end Insertion.Rows
