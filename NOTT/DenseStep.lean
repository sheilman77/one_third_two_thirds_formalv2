import NOTT.DenseMax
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

theorem goDextra (l : i<j) (w : j<s.K) (z : s.Above i h)
    (q : Ideals.Sub (preds s.R (s.g j)) (preds s.R (s.g i)))
    (f : 1000000*s.last j≤m*s.N)
    (b : 1≤s.block i j) : s.Above j (stepD h m + 208300) := by
  have e := (Cuts.earlier s.prof s.world l w q).1
  unfold block at b
  have a := Int.mul_le_mul_of_nonneg_right b (Int.le_of_lt s.positive)
  have v := Int.mul_le_mul_of_nonneg_right
    (floor_mul (124855*h+33315000000-24855*m) (by decide : (0:Int)<100000)) (Int.le_of_lt s.positive)
  change 100000*stepD h m*s.N≤_ at v
  rw [Int.sub_mul,Int.add_mul,Int.mul_assoc 124855,Int.mul_assoc 24855,Int.mul_assoc 100000] at v
  unfold Above Scene.last Scene.H Scene.wait Scene.N at *
  rw [Int.add_mul]
  omega


theorem covers_inside (x : s.Inside i n) (z : s.Covers k n) :
    Ideals.Sub (preds s.R (s.g i)) (preds s.R (s.g k)) := by
  intro a h
  obtain ⟨t,v,rfl⟩ := x a h
  exact z t v

variable {s : Scene d r}

namespace Delayed
variable (p : s.Delayed j)
include p

theorem dense_cover (e : DenseShape d n) (l : n≤i) (u : i<9) : s.Covers i n := by
  have := p.size
  exact fun t x => s.named_edge (by omega) (e.wide _ l u _ x)

theorem first_gap (e : DenseShape d n) (q : ¬s.Covers i n)
    (h : 9≤i) (t : i<j) (a : ∀ z, 9≤z → z<i → s.Covers z n) :
    s.Inside i n ∧ Ideals.Sub (preds s.R (s.g i)) (preds s.R (s.g (i-1))) := by
  have b := e.size
  have f : ∀ z, n≤z → z<i → s.Covers z n := by
    intro z l u
    by_cases y : z<9
    · exact p.dense_cover e l y
    exact a z (by omega) u
  have m : s.Inside i n := by
    intro x r
    obtain ⟨k,w,rfl⟩ := s.prof.cover x
    have k1 := Tree.increasing s.prof w r
    by_cases k2 : k<n
    · exact ⟨k,k2,rfl⟩
    exact False.elim (q (fun l u => s.world.strict.trans (f k (by omega) k1 l u) r))
  exact ⟨m,s.covers_inside m (f _ (by omega) (by omega))⟩

def firstBound (i : Nat) :=
  stepD (bench 8985000 i) 7721000 + (if i=9 then 208300 else 0)

theorem first_bound (v : NoSides d) (x : s.Above 8 8985000) (e : DenseShape d n)
    (q : ¬s.Covers i n) (h : 9≤i) (t : i<j) (a : ∀ z, 9≤z → z<i → s.Covers z n) :
    s.Above i (firstBound i) := by
  have w := p.in_range
  obtain ⟨m,b⟩ := p.first_gap e q h t a
  have r := p.dense_max v e m q
  have z := p.start x h (by omega : i≤j)
  rw [firstBound]
  by_cases l : i=9
  · subst i
    rw [if_pos rfl]
    apply s.goDextra (by decide) (by omega) z b r
    have y := e.size
    have g := p.size
    exact s.extra (s.named_edge (by omega) (e.last 6 (by decide)))
      (s.covers_inside m (p.dense_cover e (by omega) (by decide)))
  rw [if_neg l,Int.add_zero]
  exact s.goD (by omega) (by omega) z b r

#print axioms Insertion.Rows.Scene.Delayed.first_bound
end Delayed
end Scene
end
end Insertion.Rows
