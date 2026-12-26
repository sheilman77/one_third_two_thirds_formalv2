import NOTT.NoSideTests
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

def DeepNine (d : List Nat) := ∃ t, 3≤t ∧ t<8 ∧ (d.getD 8 0).testBit t=true

structure DenseNine (d : List Nat) : Prop where
  last : ∀ i, i≤6 → (d.getD 8 0).testBit i=true
  small : ∀ i, 3≤i → i<9 → d.getD i 0=7 → i≤4

structure DenseShape (d : List Nat) (n : Nat) : Prop extends DenseNine d where
  size : n=4 ∨ n=6
  wide : ∀ i, n≤i → i<9 → ∀ k, k<n → (d.getD i 0).testBit k=true
  edge : n=6 → (d.getD 5 0).testBit 3=true

namespace Scene
variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem bare (q : NoSides d) : 1000000*s.H 8≤9442000*s.N := by
  apply Int.le_of_not_gt
  intro a
  exact p.direct (bare_test p.low p.high) a (by rw [p.nested q];simp)

theorem not_flat (q : NoSides d) (x : s.Above 8 8985000) (w : 10≤j) : ¬s.Flat (j-1) := by
  intro a
  have u := p.jump q x (by omega) (by omega) a
  exact p.end_test (jump_test w p.high) u p.time (by rw [p.nested q];simp)

theorem prior (q : NoSides d) (x : s.Above 8 8985000) (e : DeepNine d) :
    ∃ i, s.Prior i (j-1) := by
  have l := p.low
  have w := p.in_range
  by_cases b : j=9
  · subst j
    obtain ⟨i,t,a,u⟩ := e
    exact ⟨i,t,s.named_edge (by have := p.size;omega) u,a⟩
  apply Classical.byContradiction
  intro n
  exact p.not_flat q x (by omega) (s.no_prior (by omega) (fun i t => n ⟨i,t⟩))

theorem count_one (q : NoSides d) (a : s.Prior i (j-1)) : 1≤s.block (j-1) j := by
  have := card_drop s.roster (p.counts q a)
  unfold block;omega

theorem deep (q : NoSides d) (e : DeepNine d) : 1000000*s.H 8≤9245000*s.N := by
  apply Int.le_of_not_gt
  intro a
  change s.Above 8 9245000 at a
  obtain ⟨i,t⟩ := p.prior q (a.lower (by decide)) e
  obtain ⟨r,b⟩ := one_test p.low p.high
  exact p.bonus_test r (p.start a p.low (Nat.le_refl _)) (p.nested q) (p.count_one q t) b

theorem no_two (q : NoSides d) (x : s.Above 8 8985000)
    (a : s.Prior i (j-1)) (b : s.Prior k (j-1)) : i=k := by
  apply Classical.byContradiction
  intro n
  obtain ⟨e,t⟩ := two_test p.low p.high
  exact p.bonus_test e (p.start x p.low (Nat.le_refl _)) (p.nested q) (p.two q a b n) t

theorem dense_data (q : NoSides d) (x : s.Above 8 8985000) (e : DenseNine d) :
    10≤j ∧ j≤13 ∧ ∃ i, s.Prior i (j-1) ∧ s.Flat i := by
  have z := p.size
  have l := p.low
  have w := p.in_range
  have a : 10≤j := by
    by_cases y : j=9
    · subst j
      have f := p.no_two q x
        (show s.Prior 3 (9-1) from ⟨by decide,s.named_edge (by omega) (e.last 3 (by decide)),by decide⟩)
        (show s.Prior 4 (9-1) from ⟨by decide,s.named_edge (by omega) (e.last 4 (by decide)),by decide⟩)
      omega
    omega
  obtain ⟨i,t⟩ := p.prior q x ⟨3,by decide,by decide,e.last 3 (by decide)⟩
  have y := t.2.2
  refine ⟨a,?_,i,t,s.no_prior (by omega) ?_⟩
  · apply Nat.le_of_not_gt
    intro h
    obtain ⟨r,b⟩ := later_test h p.high
    exact p.bonus_test r (p.start x p.low (Nat.le_refl _)) (p.nested q) (p.count_one q t) b
  rintro k ⟨u,b,h⟩
  have := p.no_two q x t (show s.Prior k (j-1) from ⟨u,s.world.strict.trans b t.2.1,by omega⟩)
  omega

#print axioms Insertion.Rows.Scene.Delayed.deep
#print axioms Insertion.Rows.Scene.Delayed.dense_data
end Delayed
end Scene
end
end Insertion.Rows
