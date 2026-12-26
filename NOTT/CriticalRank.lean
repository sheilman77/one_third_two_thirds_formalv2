import NOTT.TenthRank
import NOTT.ExactTests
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

theorem strong_step (x : s.Above 8 9530000) (a : 10≤j)
    (e : s.Lacks (j-1) j) (q : s.Lone (j-1) 3) (v : s.R (s.g 3) (s.g (j-2))) :
    s.Above (j-1) (stepD (bench 9530000 (j-1)) 5360000) := by
  have w := p.in_range
  have b := p.lone_great (by omega) e q
  have t := p.start x (by omega : 9≤j-1) (by omega)
  have l : 1000000*s.last (j-1)≤5360000*s.N := p.last_lone (by omega) e q
  apply s.goD (by omega) (by omega) t _ l
  intro i h
  rw [show j-1-1=j-2 by omega]
  rcases b.all i h with rfl|f
  · exact v
  exact s.world.strict.trans f v

theorem critical_bound (v : ExactNine d) (x : s.Above 8 9530000) (a : 10≤j)
    (e : s.Lacks (j-1) j) (q : s.Lone (j-1) 3) : s.Above (j-1) (critical j) := by
  have w := p.in_range
  have l : 1000000*s.last (j-1)≤5360000*s.N := p.last_lone (by omega) e q
  have u := p.size
  by_cases y : j=10
  · subst j
    exact p.strong_step x a e q (s.named_edge (by omega) v.pair.1)
  by_cases z : j=11
  · subst j
    by_cases t : s.R (s.g 3) (s.g 9)
    · exact (p.strong_step x a e q t).lower critical_11
    have m := s.goL (by decide : 8<9) (by omega) x (p.tenth_rank v t)
    exact s.goL (by decide : 9<10) (by omega) m l
  rw [critical,if_neg y,if_neg z]
  exact s.goL (by omega) (by omega) (p.start x (by omega : 9≤j-1) (by omega)) l

theorem single_test (v : ExactNine d) (x : s.Above 8 9530000) (a : 10≤j)
    (e : s.Lacks (j-1) j) (q : s.Lone (j-1) (rootIndex (s.digitAt j))) : False := by
  have w := p.in_range
  have g := p.size
  rcases p.side with t|t
  · have z := p.miss_one (by omega) (by omega) q.1
    have r := p.time_cap
    rw [t] at q r z
    have l : 1000000*s.last (j-1)≤6360000*s.N := p.last_lone (by omega) e q
    have m := s.goL (by omega) (by omega) (p.start x (by omega : 9≤j-1) (by omega)) l
    exact p.end_test (exact_left a p.high) m r z
  rw [t] at q
  have l := p.critical_bound v x a e q
  obtain ⟨b,z,i,k⟩ := exact_right a p.high
  have f : s.digitAt 3=3 := (s.letter (by omega)).symm.trans v.left
  exact p.end_test k l p.time (p.erase_right (by omega) e t q f l z i)

#print axioms Insertion.Rows.Scene.Delayed.single_test
end Delayed
end Scene
end
end Insertion.Rows
