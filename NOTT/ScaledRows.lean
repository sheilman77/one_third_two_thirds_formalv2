import NOTT.ScaledWait

/- Transfer to the actual input type of the old Appendix E proof.
   n is the common denominator. p is its multiplicity over the
   number of extensions S. E is ell in millionths of n. The identity
   b*E = 10^6*p*P*S is exact, with no rounding of ell. -/
namespace Insertion.ToLedger
open Rank Rank.One Ledger.LocalPrices
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 26000

variable {q : Insertion.Pair} {p E n : Int}

structure Units (q : Insertion.Pair) (p n E : Int) : Prop where
  pos : 0 < p
  common : n=p*q.law.S
  exact : q.law.b*E=unit p*q.law.P*q.law.S

theorem make (q : Insertion.Pair) (s : q.law.Setup) {m : Int} (v : 0 < m) :
    Units q (q.law.b*m) (q.law.b*m*q.law.S) (unit m*q.law.P*q.law.S) :=
  ⟨Int.mul_pos s.pos v,rfl,by unfold unit;ipoly⟩

theorem positive (a : q.law.Setup) (u : Units q p n E) : 0 < unit p*q.law.S := by
  have s := a.rare
  have b := Law.pp a
  have m := u.pos
  exact Int.mul_pos (by unfold unit;omega) (by omega)

theorem threshold (a : q.law.Setup) (u : Units q p n E) (k : Int) :
    E ≤ 1000*k*n ↔ 1000*q.law.P ≤ k*q.law.b := by
  have t := positive a u
  have eq : unit p*q.law.S*(k*q.law.b)=1000*(q.law.b*(1000*k*n)) := by
    rw [u.common];unfold unit;ipoly
  have eq' : unit p*q.law.S*(1000*q.law.P)=1000*(q.law.b*E) := by rw [u.exact];ipoly
  constructor
  · intro h
    apply Int.le_of_mul_le_mul_left _ t
    rw [eq,eq']
    have := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt a.pos);omega
  · intro h
    apply Int.le_of_mul_le_mul_left _ a.pos
    have v := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt t)
    rw [eq,eq'] at v
    omega

theorem lower (a : q.law.Setup) (u : Units q p n E) : 1000000*n ≤ E := by
  apply Int.le_of_mul_le_mul_left _ a.pos
  rw [u.exact,u.common,show q.law.b*(1000000*(p*q.law.S)) = unit p*q.law.S*q.law.b by
    unfold unit;ipoly,show unit p*q.law.P*q.law.S=unit p*q.law.S*q.law.P by ipoly]
  exact Int.mul_le_mul_of_nonneg_left (Law.b_le a) (Int.le_of_lt (positive a u))

theorem slope (r : q.Results) (u : Units q p n E) :
    975*E ≤ 10000*(unit p*q.law.D-498800*n) := by
  have b := r.setup.pos
  have t : 0 ≤ unit p := by have := u.pos;unfold unit;omega
  have v := Int.mul_le_mul_of_nonneg_left r.slope t
  apply Int.le_of_mul_le_mul_left _ b
  rw [Int.mul_left_comm,u.exact,u.common]
  rw [show unit p*((4988*q.law.b+975*q.law.P)*q.law.S)=
      10000*q.law.b*(498800*(p*q.law.S))+975*(unit p*q.law.P*q.law.S) by
      unfold unit;ipoly,
      show unit p*(10000*q.law.b*q.law.D) = 10000*q.law.b*(unit p*q.law.D) by ipoly] at v
  rw [show q.law.b*(10000*(unit p*q.law.D-498800*(p*q.law.S))) =
    10000*q.law.b*(unit p*q.law.D)-10000*q.law.b*(498800*(p*q.law.S)) by ipoly]
  omega

theorem negative (r : q.Results) (u : Units q p n E) :
    10000*(unit p*q.C) ≤ 3337*E := by
  have t : 0 ≤ unit p := by have := u.pos;unfold unit;omega
  have v := Int.mul_le_mul_of_nonneg_left r.negative t
  apply Int.le_of_mul_le_mul_left _ r.setup.pos
  rw [Int.mul_left_comm q.law.b 3337,u.exact,
      show 3337*(unit p*q.law.P*q.law.S)=unit p*(3337*q.law.P*q.law.S) by ipoly,
      show q.law.b*(10000*(unit p*q.C))=unit p*(10000*q.law.b*q.C) by ipoly]
  exact v

theorem third (r : q.Results) (u : Units q p n E) (h : E ≤ 10000000*n) :
    1000*(unit p*q.C)+140*(unit p*q.Y 22)+
      min (1170000000*n) (1310000000*n-35*E) ≤ 2600*(unit p*q.law.D) := by
  have b := r.setup.pos
  have t : 0 ≤ unit p := by have := u.pos;unfold unit;omega
  have j := (threshold r.setup u 10000).mp h
  have v := r.stop.third (by omega)
  have g : q.law.b*min (1170000000*n) (1310000000*n-35*E) ≤
      unit p*(q.law.b*(2600*q.law.D-1000*q.C-140*q.Y 22)) := by
    have z : q.law.b*(1170000000*n) = unit p*(1170*q.law.b*q.law.S) := by
      rw [u.common];unfold unit;ipoly
    have y : q.law.b*(1310000000*n-35*E)=unit p*((1310*q.law.b-35*q.law.P)*q.law.S) := by
      rw [Int.mul_sub,Int.mul_left_comm q.law.b 35,u.exact,u.common]
      unfold unit;ipoly
    rcases (show 1170*q.law.b*q.law.S ≤ q.law.b*(2600*q.law.D-1000*q.C-140*q.Y 22) ∨
        (1310*q.law.b-35*q.law.P)*q.law.S ≤ q.law.b*(2600*q.law.D-1000*q.C-140*q.Y 22)
        by omega) with k|k
    · apply Int.le_trans (Int.mul_le_mul_of_nonneg_left (Int.min_le_left _ _) (Int.le_of_lt b))
      rw [z];exact Int.mul_le_mul_of_nonneg_left k t
    · apply Int.le_trans (Int.mul_le_mul_of_nonneg_left (Int.min_le_right _ _) (Int.le_of_lt b))
      rw [y];exact Int.mul_le_mul_of_nonneg_left k t
  rw [Int.mul_left_comm (unit p) q.law.b] at g
  have d := Int.le_of_mul_le_mul_left g b
  simp only [Int.mul_sub,Int.mul_left_comm (unit p) 2600,Int.mul_left_comm (unit p) 1000,
      Int.mul_left_comm (unit p) 140] at d
  omega

theorem rows (r : q.Results) (u : Units q p n E)
    (y : Penalties.Wait n (unit p*q.wy) (scale p q.Y))
    (x : Penalties.Wait n (unit p*q.wx) (scale p q.X)) :
    Rows n (unit p*q.law.D) (unit p*q.wy) (unit p*q.wx) (unit p*q.C) E
      (scale p q.Y) (scale p q.X) := by
  refine ⟨y,x,slope r u,negative r u,?_,?_,third r u⟩
  · intro h
    have f := r.stop.first ((threshold r.setup u 8100).mp h)
    have k := Int.mul_le_mul_of_nonneg_left f (Int.le_of_lt u.pos)
    rw [u.common]
    simp only [scale,unit,Int.mul_add,Int.mul_left_comm p 100,Int.mul_left_comm p 26,
      Int.mul_left_comm p 47,Int.mul_left_comm p 20,Int.mul_left_comm p 70,Int.mul_left_comm p 400,
      Int.mul_assoc 1000000] at k ⊢
    omega
  · intro h
    have f := r.stop.second ((threshold r.setup u 8100).mp h)
    have k := Int.mul_le_mul_of_nonneg_left f (Int.le_of_lt u.pos)
    rw [u.common]
    simp only [scale,unit,Int.mul_add,Int.mul_left_comm p 100,Int.mul_left_comm p 23,
      Int.mul_left_comm p 25,Int.mul_left_comm p 20,Int.mul_left_comm p 143,Int.mul_left_comm p 500,
      Int.mul_assoc 1000000] at k ⊢
    omega

#print axioms Insertion.ToLedger.rows
end Insertion.ToLedger
