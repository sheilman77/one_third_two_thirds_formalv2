module

public import NOTT.MeanOrder
public import NOTT.LocalPrices

@[expose] public section

namespace Insertion.ToLedger
open Rank Rank.One
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 22000

def unit (p : Int) := 1000000*p
def scale (p : Int) (f : Nat → Int) (k : Nat) := unit p*f k

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {p : Int}

theorem wait (h : Hyp R N L) (k : 0 < p) (x : α) :
    Penalties.Wait (p*↑L.length) (unit p*W R L x) (scale p (Pair.capped R L x)) := by
  have a := (Wait.base h.strict h.lists x).2.2.1
  have u : 0 ≤ unit p := by unfold unit;omega
  constructor
  · rw [scale,a,unit,Int.mul_assoc]
  · exact fun i => Int.mul_nonneg u (Wait.cap_nonneg h.strict h.lists x i)
  · intro i _
    have r := (h.waits x).2.2.2 i
    have q := Int.mul_le_mul_of_nonneg_left r (Int.mul_nonneg u u)
    unfold scale
    rw [show 1000000*(p*↑L.length) = unit p*↑L.length by rw [unit,Int.mul_assoc],
        ←Int.mul_sub,←Int.mul_sub,←Int.mul_sub,
        show unit p*W R L x*(unit p*(W R L x-Pair.capped R L x (i+1))) =
          unit p*unit p*(W R L x*(W R L x-Pair.capped R L x (i+1))) by ipoly,
        show unit p*(W R L x-↑L.length)*(unit p*(W R L x-Pair.capped R L x i)) =
          unit p*unit p*((W R L x-↑L.length)*(W R L x-Pair.capped R L x i)) by ipoly]
    exact q

#print axioms Insertion.ToLedger.wait
end Insertion.ToLedger
