import NOTT.ExteriorEvent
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


theorem first_index {p : Nat → Prop} (h : ∃ i, p i) :
    ∃ j, p j ∧ ∀ i, i<j → ¬p i := by
  obtain ⟨j,v⟩ := h
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases e : ∃ i, i<j ∧ p i
    · obtain ⟨i,a,b⟩ := e
      exact ih i a b
    exact ⟨j,v,fun i a b => e ⟨i,a,b⟩⟩

structure SixShape (d : List Nat) (r : Nat) : Prop where
  mode : r=6
  lower : 7≤d.length
  upper : d.length≤11
  above : ∀ i, 2≤i → i<d.length → (d.getD i 0).testBit 0=true
  endB : (d.getD (d.length-1) 0).testBit 1=true
  both : d.length=11 → ∀ i, 4≤i → i<11 → (d.getD i 0).testBit 1=true
  unique : (omissions d).Nodup

namespace Scene
variable (s : Scene d r)
theorem named_edge (b : j<d.length) (e : (d.getD j 0).testBit i=true) :
    s.R (s.g i) (s.g j) := by
  rw [s.letter b] at e
  exact (digit_bit.mp e).2

theorem first_six (p : SixShape d r) :
    ∃ j, d.length≤j ∧ j<s.K ∧ Tree.Side (digit s.R s.g j) ∧
      (∀ i, 2≤i → i<j → s.R (s.g 0) (s.g i)) := by
  have f : Future (digit s.R s.g) s.K d.length Tree.Side := by
    have e := s.mode
    have eq := p.mode
    subst r
    cases e with | six _ _ h => exact h
  obtain ⟨j,⟨l,w,q⟩,z⟩ := first_index f
  have g := s.duo_min (Or.inr (Or.inr p.mode))
  refine ⟨j,l,w,q,?_⟩
  intro i u t
  induction i using Nat.strongRecOn with
  | ind i ih =>
    by_cases b : i<d.length
    · exact s.named_edge b (p.above i u b)
    apply Classical.byContradiction
    intro no
    rcases s.split_pred g u (by omega) no with r|⟨k,v,o,h⟩
    · have a : digit s.R s.g i=2 := by
        apply Tree.ext
        intro m
        rw [digit_bit,r,show (2:Nat)=2^1 by rfl,Nat.testBit_two_pow,decide_eq_true_eq]
        exact ⟨fun h => Tree.inject s.prof (by have := s.many;omega) (by
            have := s.plenty;unfold Scene.K at *;omega) h.2.symm,fun h => by subst m;exact ⟨by omega,rfl⟩⟩
      exact z _ t ⟨by omega,by omega,Or.inl a⟩
    exact no (s.world.strict.trans (ih k o v (by omega)) h)

theorem only_pair (g : digit s.R s.g j<4) :
    ∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1 := by
  intro x v
  obtain ⟨i,b,rfl⟩ := s.prof.cover x
  have a : i<2 := small_index g ((pred_actual s.prof b).mpr v)
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;> simp

theorem six_data (p : SixShape d r) :
    ∃ j, d.length≤j ∧ j≤25 ∧ j+1<s.K ∧ s.FarBlock j 2 ∧
      (∀ x, s.R x (s.g j) → x=s.g 0 ∨ x=s.g 1) ∧
      1000000*s.last j≤3245000*s.N ∧ s.missed (j-1) j≤s.escaped := by
  obtain ⟨j,l,w,b,q⟩ := s.first_six p
  have t : digit s.R s.g j<2^2 := by unfold Tree.Side at b;omega
  have a := p.lower
  have g := s.only_pair t
  have m := s.duo_max (Or.inr (Or.inr p.mode)) g
  have e := s.wait_range w (by have := s.positive;omega)
  refine ⟨j,l,e,by have := s.plenty;omega,s.far_bits w t,g,m,
    s.escape_bound (by omega) p.unique g (q _ (by omega) (by omega)) ?_⟩
  by_cases h : j=d.length
  · subst j
    exact Or.inl (s.named_edge (by omega) p.endB)
  exact Or.inr ⟨by omega,by omega⟩

#print axioms Insertion.Rows.Scene.six_data
end Scene
end
end Insertion.Rows
