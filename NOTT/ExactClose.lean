import NOTT.CriticalRank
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

theorem several_test (x : s.Above 8 9530000) (l : 9≤i) (u : i<j-1)
    (g : s.Lacks i j) (q : s.Lone i (rootIndex (s.digitAt j)))
    (z : 1000000*s.missed (j-1) j≤capC (s.digitAt j)*s.N) : False := by
  have a : 11≤j := by omega
  have w := p.in_range
  rcases p.side with e|e
  · have t := p.time_cap
    rw [e] at z t
    exact p.end_test (earlier_many a p.high) (p.start x p.low (Nat.le_refl _)) t z
  rw [e] at q z
  by_cases h : 14≤j
  · exact p.end_test (later_many h p.high) (p.start x p.low (Nat.le_refl _)) p.time z
  have r : 1000000*s.last i≤5360000*s.N := p.last_lone (by omega) g q
  have y := s.goL (by omega) (by omega) (p.start x l (by omega)) r
  have n := s.goN (by omega : i<i+1) (by omega) y r
  have t := p.advance n (by omega) (by omega) (by omega : j-1<j)
  rw [show j-1-(i+1)=j-2-i by omega] at t
  exact p.end_test (tight_many a (by omega) l (by omega)) t p.time z

theorem exact_bound (v : ExactNine d) : 1000000*s.H 8≤9530000*s.N := by
  apply Int.le_of_not_gt
  intro x
  have l := p.low
  by_cases e : s.Lacks (j-1) j
  · obtain ⟨a,q|⟨⟨i,t,w,g,h⟩,z⟩⟩ := p.exact_prior v e
    · exact p.single_test v x a e q
    exact p.several_test x t w g h z
  have r := p.complete (by omega) (by omega) e
  have t : s.Above 8 9442000 := Above.lower (h:=9530000) x (by decide)
  exact p.direct (bare_test p.low p.high) t (by rw [r];simp)

#print axioms Insertion.Rows.Scene.Delayed.exact_bound
end Delayed
end Scene
end
end Insertion.Rows
