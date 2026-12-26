import NOTT.WingErasure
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
variable {s : Scene d r}


namespace Delayed
variable (p : s.Delayed j)
include p

theorem named_lacks (q : ExactNine d) (e : s.Lacks i j) (l : 3≤i) (u : i<9) :
    i=rootIndex (s.digitAt j) := by
  have n := p.size
  by_cases t : 5≤i
  · obtain ⟨v,h⟩ := q.above i t u
    unfold Lacks at e
    rcases p.side with x|x
    · rw [x] at e;exact False.elim (e (s.named_edge (by omega) v))
    rw [x] at e;exact False.elim (e (s.named_edge (by omega) h))
  unfold Lacks at e
  rcases p.side with x|x
  · rw [x] at e ⊢
    have f : (d.getD 3 0).testBit 1=true := by rw [q.left];decide
    rcases (show i=3 ∨ i=4 by omega) with rfl|rfl
    · exact False.elim (e (s.named_edge (by omega) f))
    rfl
  rw [x] at e ⊢
  have f : (d.getD 4 0).testBit 2=true := by rw [q.right];decide
  rcases (show i=3 ∨ i=4 by omega) with rfl|rfl
  · rfl
  exact False.elim (e (s.named_edge (by omega) f))

theorem exact_lone (q : ExactNine d) (e : s.Lacks i j) (n : i<j) (b : s.Lone i k) :
    k=rootIndex (s.digitAt j) := by
  obtain ⟨a,_,t⟩ := p.extra_wing n e b
  exact p.named_lacks q t b.1.1 a

theorem exact_first (q : ExactNine d) (e : s.Lacks i j) (l : 9≤i) (w : i<j)
    (f : ∀ a, 9≤a → a<i → ¬s.Lacks a j) : s.Lone i (rootIndex (s.digitAt j)) := by
  have u : ∀ k, s.Prior k i → k=rootIndex (s.digitAt j) := by
    intro k a
    have y : s.Lacks k j := fun r => e (s.world.strict.trans r a.2.1)
    exact p.named_lacks q y a.1 (Nat.lt_of_not_ge (fun z => f _ z a.2.2 y))
  obtain ⟨k,a⟩ := p.requires (by omega) w e (p.first i l w)
  rw [u _ a] at a
  exact ⟨a,u⟩

theorem exact_prior (q : ExactNine d) (e : s.Lacks (j-1) j) :
    10≤j ∧ (s.Lone (j-1) (rootIndex (s.digitAt j)) ∨
      ((∃ i, 9≤i ∧ i<j-1 ∧ s.Lacks i j ∧ s.Lone i (rootIndex (s.digitAt j))) ∧
       1000000*s.missed (j-1) j≤capC (s.digitAt j)*s.N)) := by
  have b := p.low
  have l : 10≤j := by
    by_cases t : j=9
    · subst j
      have r := p.named_lacks q e (by decide) (by decide)
      unfold rootIndex at r;split at r <;> omega
    omega
  refine ⟨l,?_⟩
  obtain ⟨i,⟨a,t,h⟩,u⟩ := first_index
    (show ∃ i, 9≤i ∧ i≤j-1 ∧ s.Lacks i j from ⟨j-1,by omega,by omega,e⟩)
  have k := p.exact_first q h a (by omega) (fun z b d n => u z d ⟨b,by omega,n⟩)
  by_cases f : s.Lone (j-1) (rootIndex (s.digitAt j))
  · exact Or.inl f
  have r : i≠j-1 := fun c => f (c ▸ k)
  refine Or.inr ⟨⟨i,a,by omega,h,k⟩,?_⟩
  obtain ⟨v,s1⟩ := p.requires (by omega) (by omega) e (p.first _ (by omega) (by omega))
  by_cases g : ∃ t, s.Prior t (j-1) ∧ v≠t
  · obtain ⟨t,x,n⟩ := g
    exact p.miss_two (by omega) (by omega) s1 x n
  have c : s.Lone (j-1) v := ⟨s1,fun t x =>
    Classical.byContradiction (fun y => g ⟨t,x,Ne.symm y⟩)⟩
  exact False.elim (f ((p.exact_lone q e (by omega) c) ▸ c))

#print axioms Insertion.Rows.Scene.Delayed.exact_prior
end Delayed
end Scene
end
end Insertion.Rows
