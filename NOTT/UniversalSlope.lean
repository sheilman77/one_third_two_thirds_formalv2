import NOTT.Period
import NOTT.WideStep

/- A proof for the infinite range. Choose the last integer mesh
   point below 439/400 and use the degree-eight polynomial to
   majorize the corrected positive shortfall up to that point. -/
namespace Insertion.Wide
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 20000

variable {a : Law}

theorem exponent {P b : Int} (p : 0 < b) (c : 42*b ≤ P) :
    ∃ j : Nat, 400*(↑j*H b) ≤ G P b ∧ G P b < 400*((↑j+1)*H b) := by
  have h : 0 < 400*H b := by unfold H;omega
  have g := grid_pos p c
  let k := G P b/(400*H b)
  have q : 0 ≤ k := Int.ediv_nonneg (Int.le_of_lt g) (Int.le_of_lt h)
  have e : 400*H b*k + G P b%(400*H b) = G P b := Int.mul_ediv_add_emod _ _
  have t := Int.emod_nonneg (G P b) (Int.ne_of_gt h)
  have w := Int.emod_lt_of_pos (G P b) h
  refine ⟨k.toNat,?_⟩
  rw [Int.toNat_of_nonneg q,show 400*(k*H b)=400*H b*k by ipoly,
      show 400*((k+1)*H b)=400*H b*k+400*H b by ipoly]
  omega

theorem propagate (s : a.Setup) (c : 42*a.b ≤ a.P) (j : Nat)
    (k : 400*(↑j*H a.b) ≤ G a.P a.b) :
    N (G a.P a.b)*a.up ↑j ≤ a.P*a.S*F (↑j*H a.b) (G a.P a.b) := by
  let g := G a.P a.b
  have gp := grid_pos s.pos c
  have np := positive gp
  have pp := Law.pp s
  have b := s.pos
  induction j with
  | zero =>
    rw [show (↑(0:Nat):Int)=0 by rfl,Law.up_zero,Int.zero_mul]
    have v := Int.mul_le_mul_of_nonneg_left s.rare (Int.le_of_lt (Int.mul_pos np pp))
    apply Int.le_of_mul_le_mul_left _ (by decide : (0:Int)<10000)
    rw [show 10000*(N g*(a.P*a.P))=N g*a.P*(10000*a.P) by ipoly,
      show 10000*(a.P*a.S*F 0 g)=a.P*a.S*(10000*F 0 g) by ipoly,
      initial,show a.P*a.S*(3337*N g)=N g*a.P*(3337*a.S) by ipoly]
    exact v
  | succ j ih =>
    rw [Int.natCast_succ,Int.add_mul,Int.one_mul] at k ⊢
    have h : 0 ≤ H a.b := by unfold H;omega
    have r : 400*(↑j*H a.b) ≤ g := by change _ ≤ g at k;omega
    have v := Int.mul_le_mul_of_nonneg_left (Law.up_growth s j) (Int.le_of_lt np)
    have w := Int.mul_le_mul_of_nonneg_left (ih r) (show 0 ≤ a.P+a.b by omega)
    have x := Int.mul_le_mul_of_nonneg_left
       (geometric b c (Int.mul_nonneg (Int.ofNat_nonneg j) h) r)
       (Int.mul_nonneg (Int.le_of_lt pp) (show 0 ≤ a.S by unfold Law.S;omega))
    rw [Int.mul_left_comm,Int.mul_left_comm (N g)] at v
    rw [Int.mul_left_comm,Int.mul_left_comm (a.P*a.S) a.P] at x
    exact Int.le_of_mul_le_mul_left (Int.le_trans v (Int.le_trans w x)) pp

theorem slope (s : a.Setup) (c : 42*a.b ≤ a.P) : Period.Slope a := by
  obtain ⟨j,k,h⟩ := exponent s.pos c
  let g := G a.P a.b
  have ng := positive (grid_pos s.pos c)
  have sch := Int.le_trans
    (Int.mul_le_mul_of_nonneg_left (Law.up_big s (↑j)) (Int.le_of_lt ng))
    (propagate s c j k)
  have fc := final_cost s.pos c (Int.ofNat_nonneg j) k h
  have lim := Int.mul_le_mul_of_nonneg_right fc (show 0 ≤ a.S by unfold Law.S;omega)
  have sh := Int.mul_le_mul_of_nonneg_left sch (show (0:Int) ≤ 10000 by decide)
  rw [show 10000*(a.P*a.S*F (↑j*H a.b) g) = 10000*a.P*F (↑j*H a.b) g*a.S by ipoly,
      show 10000*(N g*(a.b*a.short ↑j))=N g*(10000*a.b*a.short ↑j) by ipoly] at sh
  rw [Int.mul_assoc (N g)] at lim
  have z := Int.le_of_mul_le_mul_left (Int.le_trans sh lim) ng
  rw [Int.sub_mul,Int.mul_assoc (10000*a.b)] at z
  have lower := Int.mul_le_mul_of_nonneg_left (a.price_lower ↑j)
    (show 0 ≤ 10000*a.b by have := s.pos;omega)
  rw [Int.mul_add] at lower
  unfold Period.Slope
  omega

end Insertion.Wide

namespace Insertion.Period

theorem global {a : Law} (s : a.Setup) (l : a.Local) : Slope a ∧ Floor a := by
  have q : Slope a := by
    by_cases h : 1000*a.P ≤ 42000*a.b
    · exact span s l h
    · exact Wide.slope s (by omega)
  exact ⟨q,floor_of_slope s l q⟩

#print axioms Insertion.Wide.slope
#print axioms Insertion.Period.global
end Insertion.Period
