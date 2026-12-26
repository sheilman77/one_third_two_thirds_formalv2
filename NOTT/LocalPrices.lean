import NOTT.Penalty
import NOTT.Overlap

/- Appendix D. The uncapped and three capped inequalities at the true
   distances. The switch in K at ell=4 is represented by a minimum.
   ell, d, actual capped expectations and C use 10^6*N units.
   u is the wait of b (the previous index), w the wait of a. -/
namespace Ledger.LocalPrices
open Rect1.Bridge Penalties
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 12000

structure Rows (N d u w C ell : Int) (b a : Nat → Int) : Prop where
  prev : Wait N u b
  curr : Wait N w a
  slope : 975*ell ≤ 10000*(d-498800*N)
  negative : 10000*C ≤ 3337*ell
  first : ell ≤ 8100000*N →
    100*C + 26*b 22 + 47*b 2 + 20*b 5 + 70000000*N ≤ 400*d
  second : ell ≤ 8100000*N →
    100*C + 23*a 22 + 20*b 22 + 25*b 2 + 20*b 5 + 143000000*N ≤ 500*d
  third : ell ≤ 10000000*N →
    1000*C + 140*b 22 + min (1170000000*N) (1310000000*N-35*ell) ≤ 2600*d

theorem bounds {N d u w C ell : Int} {a b : Nat → Int} (hn : 0 < N)
    (z : Rows N d u w C ell b a) : Prices N d u w C := by
  have low := z.slope
  have neg := z.negative
  obtain ⟨c1,c2,c3,_⟩ := Penalties.all hn z.prev
  have extra := (Penalties.all hn z.curr).2.2.2
  constructor
  · omega
  · intro q
    have s := z.first (by omega)
    exact ⟨_,c1,by omega⟩
  · intro q
    have s := z.second (by omega)
    exact ⟨_,_,c2,extra,by omega⟩
  · intro q
    have s := z.third (by omega)
    exact ⟨_,c3,by omega⟩

open Overlap
def reversal (x : Matrix) (k r : Nat) := if x.present r k then x.prob r (k+1) else 0
def stops (x : Matrix) (k r : Nat) := if x.present r k then 0 else active x r (k+1)

/-- Count prefixes at which b has arrived using the conditional last
    probability. The second count stops before b or a successor of a. -/
structure Stopping (a : Data) (x : Matrix) (k : Nat) : Prop where
  biased : 1000000*total (reversal x k) x.endRow ≤ x.copies*(33370*a.N)
  length : 1000000*a.N*total (stops x k) x.endRow ≤
    x.copies*(a.C (k+1)+a.T (k+1)-a.T k)

theorem stopped {a : Data} {x : Matrix} {k : Nat} (s : Stopping a x k)
    (hn : 0 < a.N) (hc : 0 < x.copies)
    (hp : 0 ≤ a.L (k+1))
    (q : x.copies*a.G (k+1) = 1000000*total (fun r => ov a x r (k+1)) x.endRow) :
    a.G (k+1)*a.N ≤ 33370*a.N*a.N + (a.C (k+1)+a.T (k+1)-a.T k)*a.L (k+1) := by
  have z : total (fun r => ov a x r (k+1)) x.endRow ≤
      total (fun r => reversal x k r + a.L (k+1)*stops x k r) x.endRow := by
    apply sum_mono
    intro r _
    unfold ov reversal stops active bit
    by_cases present : x.present r k = true
    · rw [if_pos present,if_pos present,Int.mul_zero,Int.add_zero]
      exact Int.min_le_right _ _
    rw [if_neg present,if_neg present,Int.zero_add]
    by_cases g : 0 < x.prob r (k+1)
    · simp [g]; omega
    · simp [g]; omega
  rw [plus,factor] at z
  have u := Int.mul_le_mul_of_nonneg_left z (by decide : (0:Int) ≤ 1000000)
  rw [←q,Int.mul_add] at u
  have v := Int.mul_le_mul_of_nonneg_right (Int.le_trans u
    (Int.add_le_add_right s.biased (1000000*(a.L (k+1)*total (stops x k) x.endRow))))
    (Int.le_of_lt hn)
  have t := Int.mul_le_mul_of_nonneg_right s.length hp
  apply Int.le_of_mul_le_mul_left _ hc
  rw [Int.mul_add]
  rw [Int.add_mul] at v
  rw [Int.mul_assoc x.copies] at t
  apply Int.le_trans _ (Int.add_le_add_left t _)
  simp only [Int.mul_comm,Int.mul_left_comm,Int.mul_assoc] at v ⊢
  exact v

#print axioms bounds
#print axioms stopped
end Ledger.LocalPrices
