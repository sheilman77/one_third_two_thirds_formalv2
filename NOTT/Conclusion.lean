import NOTT.InitialRange
import NOTT.LocalPrices
import NOTT.Mix
import NOTT.Bound

/- Conditional theorem for the displacement calculation. Local inputs
   are formulated before shifting scores or selecting any table.
   See the accompanying guide for the remaining poset implications. -/
namespace Ledger
open SpanStep Geometry Overlap LocalPrices
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 15000

/-- One pair of adjacent incomparable labels. E is ell in units of 10^6*N.
    The formula shift is the right-hand inequality of (29), after clearing
    denominators, for all nonnegative integer shifts. -/
structure Pair (a : Data) (x : Matrix) (k : Nat) (E : Int) (b c : Nat → Int) : Prop where
  lower : 1000000*a.N ≤ E
  rows : Rows a.N (a.T (k+1)-a.T k) (a.U k) (a.U (k+1)) (a.C (k+1)) E b c
  stop : Stopping a x k
  shift : ∀ j, Forward.Shift (1000000*a.N) E
    (a.G (k+1)*a.N - (a.T (k+1)-a.T k)*a.L (k+1))
    (100000*a.N*a.N + E*a.L (k+1)) (a.L (k+1)) j

/-- The hypotheses on the actual data. They refer to no proposed
    certificate row, optimizer, trajectory or displacement output. -/
structure Hypotheses (a : Data) (x : Matrix) : Prop where
  geometry : Primitive a
  prefixes : Assumptions a x
  adjacent : ∀ k, k < a.last → 0 < a.F (k+1) → ∃ E b c, Pair a x k E b c

variable {a : Data} {x : Matrix} (h : Hypotheses a x)
include h

theorem gap_ceiling {k : Nat} (hk : k < a.last) :
    a.T (k+1)-a.T k ≤ 41000000*a.N := by
  have t := (First.background h.geometry h.prefixes).initialD
  have v := h.geometry.ceiling (k+1) (by omega)
  have l := h.geometry.floor k (by omega)
  rw [Nat.add_mul,Nat.one_mul,SpanStep.add] at v
  change a.T (k+1) ≤ mul (k*1000000) a.N + 1000000*a.N at v
  omega

theorem affine {k : Nat} (hk : k < a.last)
    {E : Int} {b c : Nat → Int} (z : Pair a x k E b c) :
    a.G (k+1)*a.N ≤ 62100*a.N*a.N +
      (a.T (k+1)-a.T k-225000*a.N)*a.L (k+1) := by
  have t := gap_ceiling h hk
  have l := z.rows.slope
  have n := h.geometry.positive
  have pos : 0 < 1000000*a.N := by omega
  have large := z.lower
  have bnd : 621*E+225*(1000000*a.N) < 259*(1000*(1000000*a.N)) := by omega
  obtain ⟨j,top,lo,hi⟩ := Forward.choose pos large bnd
  have np : 0 ≤ 100000*a.N*a.N + E*a.L (k+1) :=
    Int.add_nonneg (Int.mul_nonneg (by omega) (by omega))
      (Int.mul_nonneg (by omega) (h.geometry.probability _ hk))
  have e := Forward.mix pos large np top rfl lo hi (z.shift j) (z.shift (j+1))
  simp only [Int.mul_add,Int.add_mul,Int.sub_mul,Int.mul_sub,Int.mul_assoc] at e ⊢
  omega

theorem inputs : Inputs a := by
  refine ⟨First.background h.geometry h.prefixes,?_⟩
  intro k hk p
  obtain ⟨E,b,c,z⟩ := h.adjacent k hk p
  have hn := h.geometry.positive
  exact ⟨LocalPrices.bounds hn z.rows, affine h hk z, stopped z.stop hn h.prefixes.copies
    (h.geometry.probability _ hk) (h.prefixes.expectation _ hk)⟩

theorem all_passes :
    a.D ≤ 197000*a.N ∧ a.W < 27000000*a.N ∧
    a.D ≤ 148700*a.N ∧ a.W < 22000000*a.N ∧
    a.D ≤ 135600*a.N ∧ a.W < 20250000*a.N :=
  bounds (Overlap.facts h.prefixes (Geometry.estimates (inputs h)))

/-- D ≤ 1.356 < 1.36 and W* < 20.25. -/
theorem displacement :
    a.D ≤ 135600*a.N ∧ a.D < 136000*a.N ∧ a.W < 20250000*a.N := by
  obtain ⟨d,w⟩ := (all_passes h).2.2.2.2
  have z := h.geometry.positive
  exact ⟨d,by omega,w⟩

#check all_passes
#check displacement
#print axioms all_passes
#print axioms displacement
end Ledger
