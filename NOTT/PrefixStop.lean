import NOTT.PrefixRecord
import NOTT.ShiftPower
set_option backward.isDefEq.respectTransparency false

namespace Insertion.Prefix
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {a b : α} {i : Nat} {m : Int} {Q : (α → Prop) → α → Int}

open Ledger.Overlap ToLedger
variable {p : Int} {z : Ledger.Data} {g : Nat → α}

open Ledger.LocalPrices
namespace Record
variable (v : Record R K L g p z m Q)
include v

theorem reverse_time (h : Uniform L K m Q) (k : Nat) :
    Ledger.total (reversal (observe L K z g Q) k) (observe L K z g Q).endRow =
      m*(link R K L z g k).law.cdf 0 := by
  have t := by_time v.layout.hyp.lists h (back z g (k+1)) (back z g k) 0
  rw [←integrate v.copies] at t
  apply Eq.trans _ t
  apply sum_eq
  intro r _
  simp only [reversal,observe,decide_eq_true_eq,earlyB,Int.natCast_zero,Int.add_zero,back]
  split <;> simp

theorem halt_count (k : Nat) :
    Ledger.total (stops (observe L K z g Q) k) (observe L K z g Q).endRow =
      count L K (halt Q (back z g (k+1)) (back z g k)) := by
  rw [←integrate v.copies]
  apply sum_eq
  intro r _
  simp only [stops,observe,decide_eq_true_eq,halt,moving,active,bit,back]

theorem stopping (h : Uniform L K m Q) (k : Nat) (hk : k < z.last)
    (s : (link R K L z g k).law.Setup) :
    Stopping z (observe L K z g Q) k := by
  have l := v.layout
  constructor
  · rw [v.reverse_time h k,Law.cdf_zero s]
    have t := s.rare
    have u : (link R K L z g k).law.S=↑L.length := by simp only [link,Pair.data,Pair.S_eq]
    rw [u] at t
    have r := Int.mul_le_mul_of_nonneg_left t (Int.le_of_lt v.positive)
    change _ ≤ ↑L.length*(33370*z.N)
    rw [←v.unit_eq,Int.mul_left_comm (↑L.length:Int),Int.mul_left_comm _ (10:Int),
      Int.mul_comm (↑L.length:Int) m]
    rw [Int.mul_left_comm,Int.mul_left_comm m 3337] at r
    omega
  · rw [v.halt_count k,v.cost k hk,Int.add_sub_assoc,l.diff (by omega) hk]
    have b := stopped_span l.hyp.strict l.hyp.lists h v.positive (back z g (k+1)) (back z g k)
    apply Int.le_trans (Int.mul_le_mul_of_nonneg_left b (show 0 ≤ 1000000*z.N by have := l.size;omega))
    change 1000000*z.N*((link R K L z g k).C+_) ≤ ↑L.length*_
    rw [l.common,←Int.mul_add,ToLedger.unit,
      show ∀ t : Int, 1000000*(p*↑L.length)*t=↑L.length*(1000000*p*t) by intro t;ipoly]
    exact Int.le_refl _

theorem scaled (h : Uniform L K m Q) (k : Nat) (hk : k < z.last) (j : Nat) :
    ↑L.length*(z.G (k+1)*z.N-(z.T (k+1)-z.T k)*z.L (k+1)+↑j*(1000000*z.N)*z.L (k+1)) ≤
    100000*z.N*z.N*(link R K L z g k).law.cdf ↑j +
    1000000*z.N*z.L (k+1)*(link R K L z g k).law.short ↑j := by
  have l := v.layout
  have b := payment l.hyp.strict l.hyp.lists h v.positive (back z g (k+1)) (back z g k)
    j (v:=z.L (k+1))
  have r := Int.mul_le_mul_of_nonneg_left b (show 0 ≤ 1000000*z.N by have := l.size;omega)
  rw [Int.mul_comm 1000000 z.N,Int.mul_assoc z.N,←v.expected (k+1) hk,Int.mul_comm z.N 1000000] at r
  let d := mean L (back z g k)-mean L (back z g (k+1))
  let c := (link R K L z g k).law
  let y := z.L (k+1)
  change z.N*(↑L.length*z.G (k+1)) ≤
    1000000*z.N*(m*c.cdf ↑j+y*(d-↑j*↑L.length+c.short ↑j)) at r
  rw [l.diff (by omega) hk]
  have t : 1000000*z.N*(m*c.cdf ↑j+y*(d-↑j*↑L.length+c.short ↑j)) =
      100000*z.N*z.N*c.cdf ↑j+1000000*z.N*y*c.short ↑j+
      ↑L.length*(ToLedger.unit p*d*y-↑j*(1000000*z.N)*y) := by
    rw [show 1000000*z.N*(m*c.cdf ↑j+y*(d-↑j*↑L.length+c.short ↑j)) =
      100000*z.N*(10*m)*c.cdf ↑j+1000000*z.N*y*(d-↑j*↑L.length+c.short ↑j) by ipoly,
      v.unit_eq,l.common,ToLedger.unit]
    ipoly
  rw [t] at r
  change ↑L.length*(z.G (k+1)*z.N-ToLedger.unit p*d*y+↑j*(1000000*z.N)*y) ≤
    100000*z.N*z.N*c.cdf ↑j+1000000*z.N*y*c.short ↑j
  rw [show ↑L.length*(z.G (k+1)*z.N-ToLedger.unit p*d*y+↑j*(1000000*z.N)*y) =
      z.N*(↑L.length*z.G (k+1))-↑L.length*(ToLedger.unit p*d*y-↑j*(1000000*z.N)*y) by ipoly]
  omega

#print axioms Insertion.Prefix.Record.stopping
#print axioms Insertion.Prefix.Record.scaled
end Record
end Insertion.Prefix
