import NOTT.WidePoly

namespace Insertion.Wide
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 30000
set_option Elab.async false

def G (P b : Int) := 439*(100*P+49*b)
def H (b : Int) := 100*b
def quad (g e : Int) := 160000*(g*g)-400*g*(439*e)+439*e*(439*e)

variable {P b x : Int}

theorem grid_pos (p : 0 < b) (c : 42*b ≤ P) : 0 < G P b := by unfold G;omega

theorem coefficient (p : 0 < b) (c : 42*b ≤ P) :
    (P+b)*(2*(G P b*G P b)) ≤
      P*(2*(G P b*G P b)+2*G P b*(439*H b)+(439*H b)*(439*H b)) := by
  obtain ⟨d,h,rfl⟩ : ∃ d : Int, 0 ≤ d ∧ P=42*b+d := ⟨P-42*b,by omega,by omega⟩
  have m := Int.le_of_lt p
  unfold G H
  ipositivity
  · decide +kernel
  · simp [IZ.good,m,h]

theorem geometric (p : 0 < b) (c : 42*b ≤ P)
    (hx : 0 ≤ x) (limit : 400*x ≤ G P b) :
    (P+b)*F x (G P b) ≤ P*F (x+H b) (G P b) := by
  let g := G P b
  have gp : 0 < g := grid_pos p c
  have q := Int.mul_le_mul_of_nonneg_right (coefficient p c) (nonneg hx (Int.le_of_lt gp))
  have r := Int.mul_le_mul_of_nonneg_left (step hx (by unfold H;omega : 0 ≤ H b) limit)
    (by omega : 0 ≤ P)
  rw [Int.mul_assoc (P+b),Int.mul_assoc P] at q
  have v := Int.le_trans q r
  rw [Int.mul_left_comm,Int.mul_left_comm P (2*(g*g))] at v
  exact Int.le_of_mul_le_mul_left v (Int.mul_pos (by decide) (Int.mul_pos gp gp))

def error (P b e : Int) :=
  160000*G P b*(21511*b)*e+40000*P*(439*e)*(439*e)

theorem worst (p : 0 < b) (c : 42*b ≤ P) :
    error P b (40000*b) ≤ 160000*(G P b*G P b)*(1559*b) := by
  obtain ⟨d,h,rfl⟩ : ∃ d : Int, 0 ≤ d ∧ P=42*b+d := ⟨P-42*b,by omega,by omega⟩
  have m := Int.le_of_lt p
  unfold error G
  ipositivity
  · decide +kernel
  · simp [IZ.good,m,h]

theorem at_most {e : Int} (p : 0 < b) (c : 42*b ≤ P) (he : 0 ≤ e) (u : e ≤ 40000*b) :
    error P b e ≤ 160000*(G P b*G P b)*(1559*b) := by
  apply Int.le_trans _ (worst p c)
  have z := grid_pos p c
  have a : 0 ≤ P := by omega
  have level : 439*e ≤ 439*(40000*b) := by omega
  unfold error
  apply Int.add_le_add
  · exact Int.mul_le_mul_of_nonneg_left u (Int.mul_nonneg (by omega) (by omega))
  · apply Int.le_trans (Int.mul_le_mul_of_nonneg_left level
         (show 0 ≤ 40000*P*(439*e) from Int.mul_nonneg (by omega) (by omega)))
    exact Int.mul_le_mul_of_nonneg_right (Int.mul_le_mul_of_nonneg_left level (by omega))
      (by omega)

theorem remainder (p : 0 < b) (c : 42*b ≤ P) {j : Int} (k : 400*(j*H b) ≤ G P b)
    (h : G P b < 400*((j+1)*H b)) :
    10000*P*quad (G P b) (G P b-400*(j*H b)) ≤
    160000*(G P b*G P b)*(10000*b*j-(4988*b+975*P)) := by
  let r := G P b-400*(j*H b)
  have lim : r ≤ 40000*b := by
    rw [Int.add_mul,Int.one_mul] at h
    unfold H at h
    unfold r H
    omega
  have z := at_most p c (show 0 ≤ r by unfold r;omega) lim
  have e : 4*(160000*(G P b*G P b)*(10000*b*j-(4988*b+975*P)) -
       10000*P*quad (G P b) (G P b-400*(j*H b))) =
      160000*(G P b*G P b)*(1559*b)-error P b r := by
    unfold r quad error H G
    ipoly
  omega

theorem final_cost (p : 0 < b) (c : 42*b ≤ P) {j : Int} (hj : 0 ≤ j)
    (k : 400*(j*H b) ≤ G P b) (h : G P b < 400*((j+1)*H b)) :
    10000*P*F (j*H b) (G P b) ≤ N (G P b)*(10000*b*j-(4988*b+975*P)) := by
  have gp := grid_pos p c
  have z := remainder p c k h
  have t := Int.mul_le_mul_of_nonneg_left (upper
      (Int.mul_nonneg hj (show 0 ≤ H b by unfold H;omega)) k) (show 0 ≤ 10000*P by omega)
  have u := Int.mul_le_mul_of_nonneg_left z (Int.le_of_lt (positive gp))
  rw [Int.mul_left_comm (10000*P),Int.mul_left_comm (10000*P) (N _)] at t
  rw [Int.mul_left_comm (N _) (160000*_)] at u
  exact Int.le_of_mul_le_mul_left (Int.le_trans t u)
    (Int.mul_pos (by decide) (Int.mul_pos gp gp))

#print axioms Insertion.Wide.geometric
#print axioms Insertion.Wide.final_cost
end Insertion.Wide
