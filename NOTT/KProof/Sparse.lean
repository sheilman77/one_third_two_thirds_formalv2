module

public import NOTT.KProof.WireTools

@[expose] public section

/- A sparse state records the writes in reverse order. Reads use the same position
   and size bound as the original array, even on a malformed image. -/
namespace NOTTKernel.Sparse
open Insertion.Gate
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev Cells := List (Nat × Pair)
def read (v : Image) (s : Cells) (y : Nat) : Pair :=
  let i := v.loc y
  if i < v.size then (s.lookup i).getD (0,0) else (0,0)

def solve (v : Image) (g : Nat) (f : Nat → Cells → Pair) : Cells :=
  (v.cone g).foldl (fun s y => (v.loc y,f y s)::s) []

def fill (v : Image) (y : Nat) (s : Cells) : Pair :=
  (v.atKey y).pred.foldl (fun a e => add a (read v s e.1) e.2)
    (if y==0 then (1,v.root) else (0,0))

def start (v : Image) : Cells :=
  let a := solve v 0 (fill v)
  solve v 0 fun y _ =>
    let b := read v a y
    (b.1,b.2+(v.atKey y).bonus*b.1)

def old (v : Image) (whole : Bool) (g : Nat) (s : Cells) (z : Nat) (b : Pair) : Pair :=
  if whole || !below g z then b else
    let x := read v s z
    (x.1+b.1,x.2+b.2)

def adjust (v : Image) (whole : Bool) (g : Nat) (s : Cells) (y : Nat) (t : Cells) : Pair :=
  let a := v.atKey y
  a.pred.foldl (fun u e => add u (old v whole g s e.1 (read v t e.1)) e.2)
    (seed whole (read v s y) a.price)

def advance (v : Image) (whole : Bool) (g : Nat) (s : Cells) : Cells :=
  solve v g (adjust v whole g s)

def bad (v : Image) (s : Cells) (y : Nat) : Bool :=
  let a := v.atKey y
  let p := read v s y
  a.price < 0 || p.1 < 0 || p.2 + a.rest*p.1 < 0

def kids (v : Image) (g : Nat) (s : Cells) : List Nat :=
  let c := v.cone g
  let b := c.filter (bad v s)
  if b.isEmpty then [] else
    c.filter fun y => y != v.last && b.any (fun z => below y z)

def still (v : Image) (g : Nat) (s : Cells) : Bool :=
  (v.cone g).all fun y => y==v.last || (read v s y == (0,0))

def visit (v : Image) (s : Cells) (nextCursor : Nat → Cells → Cursor → Option Cursor)
    (a : Cursor) (y : Nat) : Option Cursor :=
  let q := a.next
  nextCursor y (advance v q.1 y s) q.2

def test (v : Image) : Nat → Nat → Cells → Cursor → Option Cursor
  | 0,_,_,_ => none
  | n+1,g,s,a =>
    if (read v s v.last).2 < 0 then none
    else if still v g s then some a
    else (kids v g s).foldlM (visit v s (test v n)) a

def runOne (v : Image) (s : Cells) (q : Choice) : Bool :=
  let x := advance v true q.gate s
  match test v 128 q.gate x ⟨0,q.steps⟩ with
  | none => false
  | some a => a.steps.isEmpty && a.used==q.expected

def check (wire : List Int) (qs : List Choice) : Bool :=
  match build wire with
  | none => false
  | some v =>
    v.validRest && 0 ≤ (read v (start v) v.last).2 && qs.map Choice.gate == v.gates &&
      qs.all (runOne v (start v))

def agree (v : Image) (s : Cells) (t : Table) : Prop := read v s = v.get t

variable {v : Image} {s : Cells} {t : Table}

theorem write_ok (h : agree v s t) (sz : t.size = v.size) (i : Nat) (p : Pair) :
    agree v ((i,p)::s) (t.setIfInBounds i p) := by
  funext y
  have e := congrFun h y
  unfold read Image.get at e ⊢
  simp only [List.lookup_cons, Array.getElem?_setIfInBounds, sz]
  by_cases b : i = v.loc y
  · subst i
    by_cases c : v.loc y < v.size <;> simp [c]
  · simpa [b,show (v.loc y == i) = false by exact beq_eq_false_iff_ne.mpr (Ne.symm b)] using e

theorem solve_ok {f : Nat → Cells → Pair} {F : Rule}
    (h : ∀ y s t, agree v s t → f y s = F y t) (g : Nat) :
    agree v (solve v g f) (v.solve g F) := by
  have loop (l : List Nat) (s : Cells) (t : Table) (a : agree v s t) (sz : t.size = v.size) :
      agree v (l.foldl (fun s y => (v.loc y,f y s)::s) s)
        (l.foldl (fun t y => t.setIfInBounds (v.loc y) (F y t)) t) := by
    induction l generalizing s t with
    | nil => exact a
    | cons y l ih =>
      rw [List.foldl_cons, List.foldl_cons, h y s t a]
      exact ih _ _ (write_ok a sz _ _) (by simpa using sz)
  apply loop
  · funext y
    simp only [read, Image.get, Array.getElem?_replicate]
    split <;> rfl
  · simp

theorem start_ok (v : Image) : agree v (start v) v.start := by
  have a : agree v (solve v 0 (fill v)) (v.solve 0 v.fill) := by
    apply solve_ok
    intro y s t eq
    simp only [fill, Image.fill, show read v s = v.get t from eq]
  apply solve_ok
  intro y s t _
  simp only [show read v (solve v 0 (fill v)) = v.get (v.solve 0 v.fill) from a]

theorem advance_ok (h : agree v s t) (b : Bool) (g : Nat) :
    agree v (advance v b g s) (v.advance b g t) := by
  apply solve_ok
  intro y c a ha
  simp only [adjust, Image.adjust, old, includeOld,
    show read v s = v.get t from h, show read v c = v.get a from ha]

theorem test_ok (v : Image) (n g : Nat) (s : Cells) (t : Table)
    (h : agree v s t) (a : Cursor) : test v n g s a = v.test n g t a := by
  induction n generalizing g s t a with
  | zero => rfl
  | succ n ih =>
    have ve : visit v s (test v n) = v.visit t (v.test n) := by
      funext a y
      exact ih _ _ _ (advance_ok h a.next.1 y) _
    have be : bad v s = v.bad t := by
      funext y
      simp only [bad, Image.bad, show read v s = v.get t from h]
    rw [test, Image.test, ve]
    simp only [kids, Image.kids, still, Image.still, be, show read v s = v.get t from h]
    <;> rfl

theorem run_ok (v : Image) (q : Choice) : runOne v (start v) q = v.runOne v.start q := by
  simp only [runOne, Image.runOne]
  rw [test_ok v 128 q.gate _ _ (advance_ok (start_ok v) true q.gate)]
  <;> rfl

theorem check_eq (wire : List Int) (qs : List Choice) :
    check wire qs = checkWire wire qs := by
  unfold check checkWire
  cases build wire with
  | none => rfl
  | some v =>
    have re := funext (run_ok v)
    simp only [Image.verify, re, show read v (start v) = v.get v.start from start_ok v]

#print axioms check_eq
end NOTTKernel.Sparse
