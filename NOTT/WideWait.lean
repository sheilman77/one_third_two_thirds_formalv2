import NOTT.UniversalSlope

/- A second application of the polynomial majorant. Taking
   j=floor(ell), we prove E (j-V)_+ ≤ 0.908 j for ell ≥ 42. -/
namespace Insertion.Wide
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 40000
set_option Elab.async false

def plain (x g : Int) :=
  672739200*(g*g*g*g*g*g*g*g) +
  672739200*(g*g*g*g*g*g*g)*x +
  336369600*(g*g*g*g*g*g)*x*x +
  112123200*(g*g*g*g*g)*x*x*x +
  28030800*(g*g*g*g)*x*x*x*x +
  5606160*(g*g*g)*x*x*x*x*x +
  934360*(g*g)*x*x*x*x*x*x +
  133480*(g)*x*x*x*x*x*x*x +
  20022*x*x*x*x*x*x*x*x

theorem tangent {x g : Int} (lo : 24*g ≤ 25*(439*x)) (hi : 439*x ≤ g) :
    1000*g*F x g ≤ 908*(439*x)*N g := by
  have cert : ∀ i j : Int, 0 ≤ i → 0 ≤ j →
      1000*(25*i+j)*plain (24*i+j) (25*i+j) ≤ 908*(24*i+j)*N (25*i+j) := by
    intro i j a b
    unfold plain N
    ipositivity
    · decide +kernel
    · simp [IZ.good,a,b]
  have q := cert (g-439*x) (25*(439*x)-24*g) (by omega) (by omega)
  rw [show 25*(g-439*x)+(25*(439*x)-24*g)=g by omega,
      show 24*(g-439*x)+(25*(439*x)-24*g)=439*x by omega] at q
  exact q

theorem at_floor {P b j : Int} (p : 0 < b) (c : 42*b ≤ P) (u : j*b ≤ P)
    (v : P < (j+1)*b) :
    1000*P*F (j*H b) (G P b) ≤ 908*j*b*N (G P b) := by
  rw [Int.add_mul,Int.one_mul] at v
  have t : 24*G P b ≤ 25*(439*(j*H b)) := by
    unfold H G
    rw [Int.mul_left_comm j 100];omega
  have k : 439*(j*H b) ≤ G P b := by
    unfold H G
    rw [Int.mul_left_comm j 100];omega
  have y : 0 ≤ F (j*H b) (G P b) :=
    nonneg (by unfold H;rw [Int.mul_left_comm j 100];omega)
      (Int.le_of_lt (grid_pos p c))
  have z := Int.le_trans (Int.mul_le_mul_of_nonneg_right
    (show 43900*(1000*P) ≤ 1000*G P b by unfold G;omega) y) (tangent t k)
  rw [show 908*(439*(j*H b))=43900*(908*j*b) by unfold H;ipoly,
    Int.mul_assoc 43900,Int.mul_assoc 43900] at z
  exact Int.le_of_mul_le_mul_left z (by decide : (0:Int)<43900)

theorem wait_cost {a : Law} (s : a.Setup) (c : 42*a.b ≤ a.P) :
    ∃ j : Int, 42 ≤ j ∧ 1000*a.short j ≤ 908*j*a.S := by
  let j := (a.P/a.b).toNat
  have m : (↑j:Int) = a.P/a.b :=
    Int.toNat_of_nonneg (Int.ediv_nonneg (Int.le_of_lt (Law.pp s)) (Int.le_of_lt s.pos))
  have f : ↑j*a.b+a.P%a.b = a.P := by rw [m,Int.ediv_mul_add_emod]
  have z := Int.emod_nonneg a.P (Int.ne_of_gt s.pos)
  have d := Int.emod_lt_of_pos a.P s.pos
  have u : ↑j*a.b ≤ a.P := by omega
  have v : a.P < (↑j+1)*a.b := by rw [Int.add_mul,Int.one_mul];omega
  have g : 42 ≤ (↑j:Int) := by
    by_cases h : 42 ≤ (↑j:Int)
    · exact h
    have f := Int.mul_le_mul_of_nonneg_right (show (↑j:Int)+1 ≤ 42 by omega) (Int.le_of_lt s.pos)
    omega
  refine ⟨↑j,g,?_⟩
  have lim : 400*(↑j*H a.b) ≤ G a.P a.b := by
    have := s.pos
    unfold H G
    rw [Int.mul_left_comm (↑j) 100];omega
  have np := positive (grid_pos s.pos c)
  have q := Int.le_trans
    (Int.mul_le_mul_of_nonneg_left (Law.up_big s (↑j)) (Int.le_of_lt np)) (propagate s c j lim)
  have r := Int.mul_le_mul_of_nonneg_right (at_floor s.pos c u v)
    (show 0 ≤ a.S by unfold Law.S;omega)
  have t := Int.mul_le_mul_of_nonneg_left q (show (0:Int) ≤ 1000 by decide)
  let g0 := G a.P a.b
  rw [show 1000*(a.P*a.S*F (↑j*H a.b) g0)=1000*a.P*F (↑j*H a.b) g0*a.S by ipoly,
      show 1000*(N g0*(a.b*a.short ↑j))=N g0*a.b*(1000*a.short ↑j) by ipoly] at t
  rw [show 908*↑j*a.b*N g0*a.S=N g0*a.b*(908*↑j*a.S) by ipoly] at r
  exact Int.le_of_mul_le_mul_left (Int.le_trans t r) (Int.mul_pos np s.pos)

#print axioms Insertion.Wide.wait_cost
end Insertion.Wide
