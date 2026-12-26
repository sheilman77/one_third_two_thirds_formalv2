module

public import NOTT.Pass1
public import NOTT.Pass2
public import NOTT.Pass3

@[expose] public section

/- The three passes act on the same original data. The largest wait is
   bounded afresh after each pass. The clipped gap estimate suffices
   throughout, including in the first pass. -/
namespace Ledger
set_option autoImplicit false
set_option maxHeartbeats 4000000

theorem bounds {a : Data} (h : Facts a) :
    a.D ≤ 197000*a.N ∧ a.W < 27000000*a.N ∧
    a.D ≤ 148700*a.N ∧ a.W < 22000000*a.N ∧
    a.D ≤ 135600*a.N ∧ a.W < 20250000*a.N := by
  have hn := h.positive
  have one := Pass1.result h h.initialD h.initialW
  have hint : a.W < 19000000*a.N ∨
      min (4593800000*a.N) (477300000*a.N+93*a.W) ≤ 1000000000*a.N+10000*a.D := by
    by_cases t : 19000000*a.N ≤ a.W
    · exact .inr (h.incident t)
    · exact .inl (by omega)
  have w1 : a.W < 27000000*a.N := by omega
  have two := Pass2.result h (by omega) (Int.le_of_lt w1)
  have w2 : a.W < 22000000*a.N := by omega
  have three := Pass3.result h (by omega) (Int.le_of_lt w2)
  exact ⟨one,w1,two,w2,three,by omega⟩

#print axioms bounds
end Ledger
