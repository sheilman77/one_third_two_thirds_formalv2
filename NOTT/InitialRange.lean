import NOTT.Geometry
import NOTT.Overlap
import NOTT.Slope

/- The starting bounds need only the local gap estimates and Lemma 8.
   No numerical input on the size of the displacement is required. -/
namespace Ledger.First
open Geometry Overlap Initial
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

def M (a : Data) := 100000*a.N*a.N
def remainder (a : Data) (j : Nat) :=
  total a.G j*a.N - total (fun i => a.T i*a.L i) j - 2*M a
def point (a : Data) (j : Nat) := min (a.T j) a.W

variable {a : Data} {x : Matrix}
variable (g : Primitive a) (h : Assumptions a x)
include g

theorem weights : Weights a := ⟨g.positive,g.probability,g.normalize⟩

theorem monotone (k : Nat) (hk : k ≤ a.last) : a.T k ≤ a.T (k+1) := by
  have f := (g.space k hk).basic
  have t := g.positive
  omega

theorem first {j : Nat} (hj : j ≤ a.last) (p : 1 ≤ j) : 660000*a.N ≤ point a j := by
  have z := g.positive
  have w := g.high 0 (Nat.zero_le _)
  have v := g.low 0 (Nat.zero_le _)
  unfold point
  induction j with
  | zero => contradiction
  | succ j ih =>
    by_cases b : j = 0
    · subst j
      have f := (g.space 0 (Nat.zero_le _)).basic
      rw [g.zero] at f
      omega
    · have a1 := ih (by omega) (by omega)
      have t := monotone g j (by omega)
      omega

include h
theorem each_bound (j : Nat) (hj : j ≤ a.last) :
    a.G j*a.N - a.T j*a.L j ≤ M a := by
  have q := Int.mul_le_mul_of_nonneg_right (Overlap.unit (weights g) h j hj) (Int.le_of_lt g.positive)
  have t : 0 ≤ a.T j := by
    by_cases z : j=0
    · rw [z,g.zero]; omega
    have f := first g hj (by omega)
    have w := g.positive
    unfold point at f
    omega
  have n := Int.mul_nonneg t (g.probability j hj)
  unfold M
  omega

theorem next {j : Nat} (hj : j+1 ≤ a.last) :
    36*point a (j+1)*(a.G (j+1)*a.N - a.T (j+1)*a.L (j+1)) ≤
      100*M a*(point a (j+1)-point a j) := by
  have t := g.positive
  have m : 0 ≤ M a := Int.mul_nonneg (by omega) (by omega)
  have f := first g hj (by omega)
  have u := g.low (j+1) (by omega)
  have v := (g.space j (by omega)).ratio
  have p := weights g
  unfold point at f ⊢
  exact clipped m (by omega) (by omega) (g.probability (j+1) hj)
    (Int.mul_le_mul_of_nonneg_right (Overlap.unit p h (j+1) hj) (Int.le_of_lt t))
    (Overlap.wait p h (j+1) hj) (g.high (j+1) hj) (by omega) (by omega)

theorem lines (j : Nat) (hj : j ≤ a.last) (p : 1 ≤ j) :
    ∀ i, i ≤ 27 → Line (level i*a.N) (M a) (remainder a j) (point a j) i := by
  have t := g.positive
  have m : 0 ≤ M a := Int.mul_nonneg (by omega) (by omega)
  induction j with
  | zero => contradiction
  | succ j ih =>
    by_cases z : j = 0
    · subst j
      apply Initial.start t m _ (first g hj p)
      have b := each_bound g h 0 (by omega)
      have c := each_bound g h (0+1) hj
      simp only [remainder,total,Int.add_mul]
      omega
    · have lower := first g hj p
      apply family t m lower
      intro i hi below
      have prev := ih (by omega) (by omega) i hi
      have adv : point a j ≤ point a (j+1) := by
        have v := monotone g j (by omega)
        unfold point
        omega
      have s := advance m (Int.le_of_lt (Initial.positive t hi)) below adv prev
        (next g h (j:=j) hj)
      have eq : remainder a (j+1) = remainder a j + (a.G (j+1)*a.N - a.T (j+1)*a.L (j+1)) := by
        simp only [remainder,total,Int.add_mul]; omega
      rw [eq]
      exact s

theorem accumulated :
    (a.D-100000*a.N)*a.N ≤ remainder a a.last := by
  have t := Overlap.weighted (weights g) h
  unfold remainder M
  rw [Int.add_mul] at t
  rw [Int.sub_mul]
  omega

#print axioms lines

theorem initial : a.D < 2000000*a.N ∧ a.W < 250000000*a.N := by
  have t := g.positive
  have z := accumulated g h
  obtain ⟨V,d,sp,v⟩ := g.neighbor
  have w := sp.ratio
  by_cases q : a.last = 0
  · have one := each_bound g h 0 (Nat.zero_le _)
    rw [q] at z
    unfold remainder at z
    rw [total,total] at z
    have m : 0 ≤ M a := Int.mul_nonneg (by omega) (by omega)
    have neg : a.D-100000*a.N ≤ 0 := by
      apply Int.le_of_mul_le_mul_right _ t
      rw [Int.zero_mul]
      omega
    omega
  have s := lines g h a.last (Nat.le_refl _) (by omega) 27 (by decide)
  change 250000000*a.N*(36*remainder a a.last + (-575)*M a) ≤ 100*M a*point a a.last at s
  have m : 0 ≤ M a := Int.mul_nonneg (by omega) (by omega)
  have l := Int.mul_le_mul_of_nonneg_left (Int.min_le_right (a.T a.last) a.W)
    (show 0 ≤ 100*M a by omega)
  have r := Int.le_trans s l
  have b : 250000000*a.N*((36*a.D-61100000*a.N)*a.N) ≤ 100*M a*a.W := by
    apply Int.le_trans _ r
    apply Int.mul_le_mul_of_nonneg_left _ (by omega)
    unfold M
    simp only [Int.sub_mul,Int.mul_assoc] at z ⊢
    omega
  unfold M at b
  have final : 250000000*(36*a.D-61100000*a.N) ≤ 10000000*a.W := by
    apply Int.le_of_mul_le_mul_right _ (Int.mul_pos t t)
    rw [show (10000000:Int)=100*100000 by decide]
    simp only [Int.mul_assoc,Int.mul_left_comm,Int.mul_comm] at b ⊢
    exact b
  omega

theorem background : Background a :=
  ⟨g,Int.le_of_lt (initial g h).1,Int.le_of_lt (initial g h).2⟩
#print axioms initial
end Ledger.First
