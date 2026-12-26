import NOTT.Outside
import NOTT.Conclusion

/- The generic Appendix E ledger instantiated with actual local data.
   The prefix assumptions, including shifts and stopping, are addressed
   separately in the subsequent modules. -/
namespace Insertion.ToLedger
open Rank Rank.One Ledger.Geometry Ledger.Overlap
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 28000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {p : Int} {a : Ledger.Data} {g : Nat → α}

variable {x : Matrix}
structure Scores (a : Ledger.Data) (x : Matrix) : Prop where
  prob : ∀ j, j ≤ a.last → 0 ≤ a.L j
  norm : 10*Ledger.total a.L a.last=a.N
  defn : ∀ j, j ≤ a.last → a.F j*a.N=a.G j*a.N-(a.T j+550000*a.N)*a.L j
  prefixes : Assumptions a x

noncomputable def link (R : α → α → Prop) (K : Nat) (L : List (α → Int))
    (a : Ledger.Data) (g : Nat → α) (k : Nat) :=
  Pair.data R (↑K) L (back a g (k+1)) (back a g k)

structure ForwardData (R : α → α → Prop) (K : Nat) (L : List (α → Int)) (g : Nat → α)
    (p : Int) (a : Ledger.Data) (x : Matrix) (k : Nat) (E : Int) : Prop where
  exact : (link R K L a g k).law.b*E=unit p*(link R K L a g k).law.P*↑L.length
  cost : a.C (k+1)=unit p*(link R K L a g k).C
  stopped : Ledger.LocalPrices.Stopping a x k
  shift : ∀ j, Forward.Shift (1000000*a.N) E
    (a.G (k+1)*a.N-(a.T (k+1)-a.T k)*a.L (k+1))
    (100000*a.N*a.N+E*a.L (k+1)) (a.L (k+1)) j

namespace Layout
variable (c : Layout R K L g p a)
include c

theorem kept (s : Scores a x) (j : Nat) (v : j ≤ a.last) (d : 0 < a.F j) :
    a.T j < a.U j ∧ 0 < a.L j :=
  c.positive d (s.prob j v) (s.defn j v)
    (Ledger.Overlap.wait ⟨c.size,s.prob,s.norm⟩ s.prefixes j v)

theorem geometry (s : Scores a x) : Primitive a := by
  refine ⟨c.size,c.neighbor,c.zero,c.ceiling,fun j v => (c.sandwich j v).1,c.low,c.high,
    c.gap,c.three,?_,?_,s.prob,s.norm,s.defn⟩
  · intro d k v e
    exact c.single_out d v (c.kept s _ v e).1
  · intro d k v e r i _ _ w q
    exact c.pair_out d v (c.kept s _ v e).1 w q

theorem application (s : Scores a x)
    (v : ∀ k, k < a.last → 0 < a.F (k+1) → ∃ E, ForwardData R K L g p a x k E) :
    Ledger.Hypotheses a x := by
  refine ⟨c.geometry s,s.prefixes,?_⟩
  intro k d u
  obtain ⟨E,z⟩ := v k d u
  have t := c.away (i:=k) (by omega) d (c.kept s _ d u).1
  have r : Units (link R K L a g k) p a.N E := by
    refine ⟨c.pos,?_,?_⟩
    · simpa only [link,Pair.data,Pair.S_eq] using c.common
    · simpa only [link,Pair.data,Pair.S_eq] using z.exact
  obtain ⟨m,l⟩ := local_rows c.hyp (c.ordered (i:=k) (by omega) d) t.2.1 r
  refine ⟨E,scale p (Pair.capped R L (back a g k)),scale p (Pair.capped R L (back a g (k+1))),m,?_,z.stopped,z.shift⟩
  rw [c.diff (by omega) d,c.wait k (by omega),c.wait _ d,z.cost]
  exact l

theorem displacement (s : Scores a x)
    (v : ∀ k, k < a.last → 0 < a.F (k+1) → ∃ E, ForwardData R K L g p a x k E) :
    a.D ≤ 135600*a.N ∧ a.D < 136000*a.N ∧ a.W < 20250000*a.N :=
  Ledger.displacement (c.application s v)

#print axioms Insertion.ToLedger.Layout.geometry
#print axioms Insertion.ToLedger.Layout.displacement
end Layout
end Insertion.ToLedger
