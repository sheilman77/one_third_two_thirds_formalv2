import NOTT.RaceAssociation
set_option backward.isDefEq.respectTransparency false
/- The bound is rounded down after every backward step. Truncation
   by W makes the induction valid for any finite depth. -/
namespace Insertion.Cuts.Passage
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 18000000
set_option maxRecDepth 38000
variable {a b d N P J U V T B L M W : Int}

def next (d b W M : Int) := min W ((b*W+d*M)/(d+b))

def value (d a b : Int) (k : Nat) : Nat → Int
  | 0 => 0
  | n+1 => next d b (d-(k:Int)*a) (value d a b (k+1) n)

theorem numeric (h : 0<d) (r : 0≤b) (W M : Int) :
    next d b W M≤W ∧ (d+b)*next d b W M ≤ b*W+d*M := by
  refine ⟨Int.min_le_left _ _,?_⟩
  have u : 0<d+b := by omega
  have t := Int.mul_le_mul_of_nonneg_left (Int.min_le_right W ((b*W+d*M)/(d+b))) (Int.le_of_lt u)
  have v := Int.emod_nonneg (b*W+d*M) (show d+b≠0 by omega)
  have e := Int.emod_add_mul_ediv (b*W+d*M) (d+b)
  unfold next;omega

theorem backwards (h : 0<d) (r : 0≤b) (j : 0<J) (u : b*J≤d*P) (W M : Int) :
    (J+P)*next d b W M ≤ P*W+J*M := by
  let v := next d b W M
  obtain ⟨l,s⟩ := numeric h r W M
  have i := Int.mul_le_mul_of_nonneg_right u (Int.sub_nonneg_of_le l)
  have q := Int.mul_le_mul_of_nonneg_left s (Int.le_of_lt j)
  apply Int.le_of_mul_le_mul_left _ h
  have iden : d*(P*W+J*M)-d*((J+P)*v)=
      (d*P*(W-v)-b*J*(W-v))+(J*(b*W+d*M)-J*((d+b)*v)) := by ipoly
  unfold v at *;omega

theorem scalar (h : 0<d) (r : 0≤b) (j : 0<J) (n : 0<N) (p : 0≤P)
    (u : b*J≤d*P) (v : W*N≤d*T) (k : J*(T+V)≤(J+P)*U)
    (i : M*(J*N)≤d*(P*V)) : next d b W M*(J*N)≤d*(P*U) := by
  have o := Int.le_of_lt j
  have g := backwards h r j u W M
  have e := Int.mul_le_mul_of_nonneg_right g (Int.mul_nonneg o (Int.le_of_lt n))
  have z := Int.mul_le_mul_of_nonneg_left v (Int.mul_nonneg o p)
  have a := Int.mul_le_mul_of_nonneg_left i o
  have f := Int.mul_le_mul_of_nonneg_left k (Int.mul_nonneg (Int.le_of_lt h) p)
  apply Int.le_of_mul_le_mul_left _ (show 0<J+P by omega)
  rw [←Int.mul_assoc (J+P)]
  apply Int.le_trans e
  rw [show (P*W+J*M)*(J*N)=J*P*(W*N)+J*(M*(J*N)) by ipoly]
  apply Int.le_trans (Int.add_le_add z a)
  rw [show J*P*(d*T)+J*(d*(P*V))=d*P*(J*(T+V)) by ipoly,
    show (J+P)*(d*(P*U))=d*P*((J+P)*U) by ipoly]
  exact f

theorem transit (h : 0<N) (j : 0<J) (r : 0≤d) (u : b*N≤d*B)
    (v : B*J≤N*P) : b*J≤d*P := by
  apply Int.le_of_mul_le_mul_left _ h
  rw [show N*(b*J)=b*N*J by ipoly,show N*(d*P)=d*(N*P) by ipoly]
  have s := Int.mul_le_mul_of_nonneg_right u (Int.le_of_lt j)
  rw [Int.mul_assoc d] at s
  exact Int.le_trans s (Int.mul_le_mul_of_nonneg_left v r)

#print axioms Insertion.Cuts.Passage.scalar
end
end Insertion.Cuts.Passage
