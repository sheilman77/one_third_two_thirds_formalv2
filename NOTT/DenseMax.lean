import NOTT.EmptyClose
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

def Covers (i n : Nat) := ∀ k, k<n → s.R (s.g k) (s.g i)
def Inside (i n : Nat) := ∀ x, s.R x (s.g i) → ∃ k, k<n ∧ x=s.g k

theorem edge_high (a : s.High i) (k : Nat) (q : k<3) : s.R (s.g k) (s.g i) := by
  rcases (show k=0 ∨ k=1 ∨ k=2 by omega) with rfl|rfl|rfl
  · exact a.1
  · exact a.2.1
  exact a.2.2

theorem last_great (h : Cuts.Greatest s.R (s.g k) (s.g i)) : s.last i=s.H k := by
  have := Cuts.greatest_wait s.world h
  unfold last Scene.H Scene.wait;omega

theorem before_high (a : s.High i) {f : s.α → Int} (l : f ∈ s.L) :
    3≤f (s.g i) := by
  have p := (s.world.lists.exactList _).mp l
  have g := s.plenty
  have n : ∀ i j, i<j → j<3 → f (s.g i)≠f (s.g j) :=
    fun _ _ b c e => s.distinct b (by omega) (p.unique e)
  have := n 0 1 (by decide) (by decide)
  have := n 0 2 (by decide) (by decide)
  have := n 1 2 (by decide) (by decide)
  have := p.bound (s.g 0)
  have := p.bound (s.g 1)
  have := p.bound (s.g 2)
  have := p.respects a.1
  have := p.respects a.2.1
  have := p.respects a.2.2
  omega

theorem max_five (a : s.High 3) (b : s.High 4) (q : s.Inside i 5) :
    1000000*s.last i≤7721000*s.N := by
  have t : s.last i≤s.H 3+s.H 4-4*s.N := by
    rw [s.as_bottom]
    have h : s.H 3+s.H 4-4*s.N=tally s.L (fun f => f (s.g 3)+f (s.g 4)-2) := by
      rw [minus,plus,const];unfold Scene.H mean Scene.N;omega
    rw [h]
    apply Finite.mono;intro f l
    have m := s.before_high a l
    have n := s.before_high b l
    rcases (s.lower i l).hit with z|⟨x,e,z⟩
    · omega
    obtain ⟨k,h,rfl⟩ := q _ e
    by_cases v : k<3
    · have := ((s.world.lists.exactList _).mp l).respects (s.edge_high a k v)
      omega
    rcases (show k=3 ∨ k=4 by omega) with rfl|rfl <;> omega
  have g := s.plenty
  have := s.positive
  have m : 1000000*s.H 3≤5360000*s.N := s.rank_ub (by omega)
  have j : 1000000*s.H 4≤6360000*s.N := s.rank_ub (by omega)
  omega

variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem dense_max (a : NoSides d) (e : DenseShape d n)
    (q : s.Inside i n) (u : ¬s.Covers i n) : 1000000*s.last i≤7721000*s.N := by
  have l := p.low
  have o := p.size
  have z := e.size
  by_cases y : n=6 ∧ s.R (s.g 5) (s.g i)
  · obtain ⟨rfl,f⟩ := y
    have h := p.above3 a (by decide : 3≤5) (by omega)
    have b : s.R (s.g 3) (s.g 5) := s.named_edge (by omega) (e.edge rfl)
    have c : ∀ k, k<4 → s.R (s.g k) (s.g 5) := by
      intro k v;by_cases t : k=3
      · rw [t];exact b
      exact s.edge_high h k (by omega)
    have m : ¬s.R (s.g 4) (s.g i) := by
      intro v
      apply u
      intro k t
      by_cases j : k<4
      · exact s.world.strict.trans (c _ j) f
      rcases (show k=4 ∨ k=5 by omega) with rfl|rfl <;> assumption
    have g : Cuts.Greatest s.R (s.g 5) (s.g i) := by
      refine ⟨f,?_⟩
      intro x v
      obtain ⟨k,k1,rfl⟩ := q x v
      by_cases k2 : k=5
      · exact Or.inl (congrArg _ k2)
      have k3 : k≠4 := fun z => m (z ▸ v)
      exact Or.inr (c k (by omega))
    rw [s.last_great g]
    have t := s.plenty
    have := s.positive
    have : 1000000*s.H 5≤7360000*s.N := s.rank_ub (by omega)
    omega
  apply s.max_five (p.above3 a (by decide) (by omega)) (p.above3 a (by decide) (by omega))
  intro x v
  obtain ⟨k,b,rfl⟩ := q x v
  have t : k≠5 := by intro t;subst k;exact y ⟨by omega,v⟩
  exact ⟨k,by omega,rfl⟩

#print axioms Insertion.Rows.Scene.Delayed.dense_max
end Delayed
end Scene
end
end Insertion.Rows
