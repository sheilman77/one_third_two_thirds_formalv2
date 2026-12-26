import NOTT.PartialTests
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

structure PartialNine (d : List Nat) : Prop where
  last : (d.getD 8 0).testBit 2=true
  avoids : ∀ i, 5≤i → i<9 → ¬Wing (d.getD i 0)

structure ExactNine (d : List Nat) : Prop where
  left : d.getD 3 0=3
  right : d.getD 4 0=5
  above : ∀ i, 5≤i → i<9 → (d.getD i 0).testBit 1=true ∧ (d.getD i 0).testBit 2=true
  base : ∀ i, 5≤i → i<9 → (d.getD i 0).testBit 3=true
  pair : (d.getD 8 0).testBit 3=true ∧ (d.getD 8 0).testBit 4=true

namespace Scene
variable (s : Scene d r)
def Lone (i k : Nat) := s.Prior k i ∧ ∀ t, s.Prior t i → t=k
def Lacks (i j : Nat) := ¬ s.R (s.g (focus (s.digitAt j))) (s.g i)

theorem lone_flat (w : i<s.K) (e : s.Lone i k) : s.Flat k := by
  have t := e.1.2.2
  apply s.no_prior (by omega)
  rintro z ⟨l,a,b⟩
  have := e.2 z ⟨l,s.world.strict.trans a e.1.2.1,by omega⟩
  omega

variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem opposed (v : 3≤i) (w : i<j) (e : s.Lacks i j) (f : s.Flat i) :
    Wing (s.digitAt i) := by
  apply Classical.byContradiction;intro u
  have k := p.in_range
  have t := s.flat_wing p.mode v (by omega) f u
  have q := (kind p.side).2.2.1
  exact e (s.edge_high t _ (by omega))

theorem complete (v : 3≤i) (w : i<j) (e : ¬s.Lacks i j) : s.missed i j=0 := by
  have k := p.in_range
  have t := (kind p.side).2.2.2
  have g := s.root_one p.mode v (by omega)
  apply s.no_missed
  intro x u
  rcases (s.wing_pred t _).mp u with rfl|rfl
  · exact g
  exact Classical.byContradiction e

theorem requires (v : 3≤i) (w : i<j) (e : s.Lacks i j)
    (n : ¬Wing (s.digitAt i)) : ∃ k, s.Prior k i := by
  have k := p.in_range
  apply Classical.byContradiction
  intro t
  exact n (p.opposed v w e (s.no_prior (by omega) (fun i r => t ⟨i,r⟩)))

theorem extra_wing (a : i<j) (e : s.Lacks i j) (t : s.Lone i k) :
    k<9 ∧ Wing (s.digitAt k) ∧ s.Lacks k j := by
  have g := p.in_range
  have b := t.1.2.2
  have r : s.Lacks k j := fun v => e (s.world.strict.trans v t.1.2.1)
  have q := p.opposed t.1.1 (by omega) r (s.lone_flat (by omega) t)
  exact ⟨Nat.lt_of_not_ge (fun x => p.first _ x (by omega) q),q,r⟩

theorem lone_great (a : i<j) (e : s.Lacks i j) (t : s.Lone i k) :
    Cuts.Greatest s.R (s.g k) (s.g i) := by
  have g := p.in_range
  have b := t.1.2.2
  have f := (p.extra_wing a e t).2.2
  have h := s.root_two p.mode t.1.1 (by omega)
  refine ⟨t.1.2.1,?_⟩
  intro x v
  obtain ⟨z,w,rfl⟩ := s.prof.cover x
  by_cases l : 3≤z
  · exact Or.inl (congrArg _ (t.2 z ⟨l,v,Tree.increasing s.prof w v⟩))
  apply Or.inr
  have u := (kind p.side).1
  unfold Lacks at e f
  rcases (show z=0 ∨ z=1 ∨ z=2 by omega) with rfl|rfl|rfl
  · exact s.root_one p.mode t.1.1 (by omega)
  · rcases u with m|m
    · rw [m] at e;contradiction
    rw [m] at f;exact h.resolve_right f
  rcases u with m|m
  · rw [m] at f;exact h.resolve_left f
  rw [m] at e;contradiction

theorem last_lone (a : i<j) (e : s.Lacks i j) (t : s.Lone i k) :
    1000000*s.last i≤(1000000*↑k+2360000)*s.N := by
  have h := p.in_range
  have b := t.1.2.2
  rw [s.last_great (p.lone_great a e t)]
  exact s.rank_ub (by omega)

#print axioms Insertion.Rows.Scene.Delayed.lone_great
end Delayed
end Scene
end
end Insertion.Rows
