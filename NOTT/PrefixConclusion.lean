import NOTT.PrefixStop

/- No stopping, shift, or ledger hypothesis in Record.displacement. -/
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

theorem offer (q : Probabilities K L g z m Q) (k : Nat) (hk : k < z.last)
    (u : 0 < z.F (k+1)) :
    ∃ E, ForwardData R K L g p z (observe L K z g Q) k E := by
  obtain ⟨E,t⟩ := v.exact k hk u
  have l := v.layout
  have h := l.hyp
  have f := l.kept (v.scores q) _ hk u
  have d := l.away (i:=k) (by omega) hk f.1
  have s : (link R K L z g k).law.Setup := (h.prices (l.ordered (i:=k) (by omega) hk) d.2.1).setup
  have e : (link R K L z g k).law.S=↑L.length := by simp only [link,Pair.data,Pair.S_eq]
  have un : Units (link R K L z g k) p z.N E := by
    refine ⟨l.pos,?_,?_⟩
    · rw [e,l.common]
    · rw [e,t]
  have r : Push.Rate (link R K L z g k).law E (1000000*z.N) := by
    have a1 := ToLedger.lower s un
    have a2 := l.size
    refine ⟨s,?_,by omega,by omega⟩
    rw [t,l.common,ToLedger.unit]
    ipoly
  refine ⟨E,t,v.cost _ hk,v.stopping q.uniform k hk s,?_⟩
  intro j
  have a1 := l.size
  have b : 0 ≤ 100000*z.N*z.N := Int.mul_nonneg (by omega) (by omega)
  exact r.forward j b (Int.le_of_lt f.2) (by rw [e];exact h.size)
    (by rw [e];exact v.scaled q.uniform k hk j)

theorem displacement (q : Probabilities K L g z m Q) :
    z.D ≤ 135600*z.N ∧ z.D < 136000*z.N ∧ z.W < 20250000*z.N :=
  v.layout.displacement (v.scores q) (v.offer q)

theorem bounds (q : Probabilities K L g z m Q) (i : Nat) (hi : i < K) :
    -1356*↑L.length ≤ 1000*(mean L (g i)-↑i*↑L.length) ∧
    1000*(mean L (g i)-↑i*↑L.length) ≤ 1356*↑L.length ∧
    4*W R L (g i) < 81*↑L.length ∧ ↑L.length < 28*M R L (g i) := by
  obtain ⟨d,_,w⟩ := v.displacement q
  have x := v.layout
  have b := x.bounded i hi
  have u := x.maximal i hi
  have t := x.heavy (by have := x.size;omega) i hi
  have l : 0 < p := x.pos
  rw [x.common] at d w
  unfold dev ToLedger.unit at b
  unfold ToLedger.unit at u
  rw [Int.mul_assoc] at u
  simp only [Int.mul_assoc] at b
  refine ⟨?_,?_,?_,t⟩
  · apply Int.le_of_mul_le_mul_left _ l
    rw [Int.mul_left_comm,Int.mul_left_comm p 1000,Int.mul_sub]
    simp only [Int.mul_sub] at b;omega
  · apply Int.le_of_mul_le_mul_left _ l
    rw [Int.mul_left_comm,Int.mul_left_comm p 1356,Int.mul_sub]
    simp only [Int.mul_sub] at b;omega
  · apply Int.lt_of_not_ge
    intro e
    have := Int.mul_le_mul_of_nonneg_left e (Int.le_of_lt l)
    rw [Int.mul_left_comm,Int.mul_left_comm p 4] at this
    omega

#print axioms Insertion.Prefix.Record.displacement
#print axioms Insertion.Prefix.Record.bounds
end Record
end Insertion.Prefix
