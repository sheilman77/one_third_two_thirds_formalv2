import NOTT.FieldRates
import NOTT.TreeCover
set_option backward.isDefEq.respectTransparency false

/- Separate two obligations. Numeric concerns only finite tables on a word.
   Validity of the hypotheses that yield each weighted inequality is a
   mathematical obligation, quantified over all orders with that word. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

open Trace (Key Model Rate)
open Finite
variable {u v : Quota R g n} {z : Nat}

open Trace (Feature)
open Certificate

open Transfer Score.Check

theorem full_witness {β : Type} (N : Net β) (h : N.Graded) (s : State β)
    (b : 0≤s.cost N.last) : Witness N N.last (N.step N.last s) := by
  apply Witness.split
  · rw [Net.step,N.terminal h.toTerminal]
    simp only [Transfer.join,Net.keep,if_pos (N.refl N.last),Int.add_zero]
    exact b
  exact fun a e t => False.elim (t (h.only a e))

theorem proper_suffices {d : List Nat} {h : Charges} {β : Type} {N : Net β}
    {enc : Nat → β} {s : State β} {w t : Nat → Nat → Int}
    (table : SlotTable d h w t) (f : Matches d h w t N enc s)
    (g1 : N.Graded) (base : 0≤s.cost N.last)
    (q : ∀ z ∈ ideals d, z≠2^d.length-1 → allowed r z=true →
        Witness N (enc z) (N.step (enc z) s)) : Cleared d r h := by
  refine ⟨β,N,enc,s,w,t,table,f,g1,base,?_⟩
  intro z m u
  by_cases a : z=2^d.length-1
  · rw [a,f.last]
    exact full_witness N g1 s base
  exact q z m a u

structure Line where
  weight : Int
  coeffs : Row Field
  allowance : Int

structure Sheet where
  columns : List Field
  rows : List Line
  denominator : Int
  slack : Int

def Sheet.rounded (s : Sheet) :=
  floorRow s.denominator (combine s.rows Line.weight Line.coeffs Line.allowance s.slack)

structure Numeric (d : List Nat) (r : Nat) (s : Sheet) : Prop where
  pos : 0<s.denominator
  strict : 0<s.slack
  weights : ∀ y ∈ s.rows, 0≤y.weight
  used : ∃ y ∈ s.rows, 0<y.weight
  legal : ∀ f ∈ s.columns, f.fits d
  pass : Cleared d r (fees d s.rounded s.columns)

def record (R : α → α → Prop) (g : Nat → α) (n : Nat)
    (f : α → Int) (i : Field) := Feature.value R (named g n) f (i.read g n)

def Proven (R : α → α → Prop) (g : Nat → α) (n : Nat) (L : List (α → Int))
    (I : List Field) (y : Line) :=
  tally L (fun f => y.coeffs.atPoint I (record R g n f)) ≤ ↑L.length*y.allowance

theorem leaf_rule (p : Profile R A.length L g) (w : Roster A) (b : n≤A.length)
    (v : Valid (digit R g) A.length n r) {s : Sheet}
    (h : Numeric (word (digit R g) n) r s)
    (rows : ∀ y ∈ s.rows, 0<y.weight → Proven R g n L s.columns y) : False := by
  let m := Trace.model p.hyp.strict w (downward p b)
  have a := all_fees p b w s.rounded s.columns h.legal
  have t := sign_pass p b a m h.pass
  apply Certificate.criterion p.hyp.lists.unique p.hyp.nonempty s.columns (record R g n)
    (fun f e i _ => Feature.nonneg ((p.hyp.lists.exactList _).mp e) _ (i.read g n))
    s.rows Line.weight Line.coeffs Line.allowance h.pos h.strict h.weights h.used
    rows (Trace.projection R (named g n))
  apply m.fibers p.hyp.lists (semantic R A g n s.rounded s.columns) _
    _ _ (permit p b m v) t.2 t.1
  intro q o
  symm
  apply Rate.materialize
  exact fun i e => Feature.pays w m.ideal o _ (fits_legal p b (h.legal i e))

def Justified (k : Node) (s : Sheet) : Prop :=
  ∀ {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)} {g : Nat → α},
    Roster A → Profile R A.length L g → Ordinal.Reduced R → 40≤A.length →
    k.1.length ≤ 11 → word (digit R g) k.1.length=k.1 →
    Valid (digit R g) A.length k.1.length k.2 →
    ∀ y ∈ s.rows, 0<y.weight → Proven R g k.1.length L s.columns y

theorem closed {k : Node} {s : Sheet} (v : Numeric k.1 k.2 s)
    (h : Justified k s) : Impossible k := by
  intro α R A L g w p d many t eq a
  have r := h w p d many t eq a
  apply leaf_rule p w (by omega) a _ r
  rw [eq]
  exact v

#check Insertion.Tree.leaf_rule
#print axioms Insertion.Tree.proper_suffices
#print axioms Insertion.Tree.closed
end
end Insertion.Tree
