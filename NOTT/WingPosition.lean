import NOTT.FirstWing
set_option backward.isDefEq.respectTransparency false
/- On the first side occurrence the missed event is empty. A single
   affine estimate in the prospective label covers every j at once. -/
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

theorem wing_test (l : 16≤j) :
    Cap (Delay.limit (↑j) 441600) 100000 333922 0 0 (100000*↑j-136001) 0 := by
  refine ⟨by decide,by decide,by decide,?_,?_⟩ <;>
    unfold test lhs predFee endFee Delay.P Delay.Q Delay.limit <;> omega


namespace Scene
variable (s : Scene d r)

theorem wing_limit (v : r=7) (w : j<s.K) (u : Wing (s.digitAt j))
    (g : ∀ i, 3≤i → i<j → s.High i) : j≤15 := by
  have z := s.positive
  have m := s.wing_time v u
  have y := s.wait_range w (by omega)
  have t : j+1<s.K := by have := s.plenty;omega
  apply Nat.le_of_not_gt
  intro q
  have h := g (j-1) (by omega) (by omega)
  have l : digit s.R s.g j<2^3 := by change s.digitAt j<8;unfold Wing at u;omega
  have a := s.far_bits w l (j-1) (by omega) (by omega)
  have b : s.missed (j-1) j=0 := by
    apply s.no_missed
    intro x r
    rcases s.small_three l x r with rfl|rfl|rfl
    · exact h.1
    · exact h.2.1
    exact h.2.2
  have k := s.delay (by omega : j-1<j) t a (u:=1000000) ⟨by decide,Or.inl rfl⟩
    (wing_test q) m (by omega)
  have i := (s.bounds (by omega : j-1<s.K)).1
  rw [show (↑(j-1):Int)=↑j-1 by omega,Int.mul_sub,Int.mul_one,Int.sub_mul,
    Int.sub_mul] at i
  rw [Int.sub_mul,Int.mul_assoc] at k
  rw [Int.mul_assoc] at i
  omega

theorem degree_two (m : Middle k) (a : s.digitAt j=wing k) :
    2≤card s.A (preds s.R (s.g j)) := by
  let B := preds s.R (s.g j)
  have b := s.wing_pred a
  have n := s.plenty
  have h : B (s.g 0) := (b _).mpr (Or.inl rfl)
  have t : drop B (s.g 0) (s.g k) :=
    ⟨(b _).mpr (Or.inr rfl),Ne.symm (s.distinct (by unfold Middle at m;omega)
      (by unfold Middle at m;omega))⟩
  have := card_drop s.roster t
  have := card_drop s.roster h
  change 2≤card s.A B;omega

theorem rate32 (w : j<s.K) (l : j≤15) (m : Middle k) (e : s.digitAt j=wing k)
    {U : s.α → Prop} (h : Below (Ranked.rev s.R) U) (p : Available s.R U (s.g j)) :
    remaining s.R s.A s.K s.L U ≤ 32*remaining s.R s.A s.K s.L (drop U (s.g j)) := by
  have b := s.degree_two m e
  have a := s.world.coefficient s.prof w h p
  have z : 0<remaining s.R s.A s.K s.L (drop U (s.g j)) := s.world.dual_world.pos (above h p)
  have t := Int.mul_le_mul_of_nonneg_right (show 200*(↑j:Int)+372-
    100*↑(card s.A (preds s.R (s.g j)))≤3200 by omega) (Int.le_of_lt z)
  omega

#print axioms Insertion.Rows.Scene.wing_limit
#print axioms Insertion.Rows.Scene.rate32
end Scene
end
end Insertion.Rows
