module

public import NOTT.KProof.IndexedBoard
public import NOTT.KProof.NaturalStart

@[expose] public section

/- The proof needs a correctly linked image and its gate tests.
   Supply the image itself. Link checks all fields used by the proof, including
   the locations, order, predecessor costs, neighborhoods and charges. The
   remaining costs are bounded by the separate validRest test. -/
noncomputable section
namespace NOTTKernel.FastBoard
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph Insertion.Rows.Replay
open Insertion.Gate (Image Choice Site)
open Insertion.Certificate
open NOTTKernel.SiteCache
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 10000000

/-- Discard zero coefficients before evaluating charges at individual sites. -/
def collect (d : List Nat) (u : Row Field) : List Field → Charges :=
  List.rec (motive := fun _ => Charges) (Charges.fixed u.term) fun x _ rest =>
    bif u.coeff x == 0 then rest else Charges.add (u.coeff x) (x.fee d) rest

theorem add_zero (a b : Charges) : Charges.add 0 a b = b := by
  cases b
  simp [Charges.add]

theorem collect_eq (d : List Nat) (u : Row Field) (xs : List Field) :
    collect d u xs = fees d u xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change (bif u.coeff x == 0 then collect d u xs
      else Charges.add (u.coeff x) (x.fee d) (collect d u xs)) = _
    rw [ih, fees]
    by_cases he : u.coeff x = 0
    · simp [he, add_zero]
    · simp [he]

def links (d : List Nat) (r : Nat) (h : Charges) (v : Image) (f : Reader) : Bool :=
  (v.keys == Tree.ideals d) && decide (v.keys.Pairwise (· < ·)) &&
  (v.gates == Graph.proper d r) && (v.last == top d) && (v.root == h.root) &&
  Natural.every (fun y =>
    let s := f y
    decide (s.pos < v.size) && (v.keys[s.pos]? == some y) &&
    (s.above == Natural.filt (Gate.below y) v.keys) &&
    (s.price == h.price y) && (s.bonus == h.bonus y) &&
    (s.pred == incomingCost d h y)) v.keys


theorem links_ok {d : List Nat} {r : Nat} {h : Charges} {v : Image} {idx : Index}
    (idxOK : refresh v idx = idx)
    (ok : links d r h v (fetch v idx) = true) : Link d r h v := by
  rw [fetch_eq idxOK] at ok
  simp only [links, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq, Natural.e_eq,
    Natural.f_eq, List.all_eq_true] at ok
  obtain ⟨⟨⟨⟨⟨hk,ho⟩,hg⟩,hl⟩,hr⟩,a⟩ := ok
  exact ⟨hk, ho, hg, hl, hr, fun y m => (a y m).1.1.1.1.1,
    fun y m => (a y m).1.1.1.1.2, fun y m => (a y m).1.1.1.2,
    fun y m => (a y m).1.1.2, fun y m => (a y m).1.2, fun y m => (a y m).2⟩

def check (e : Evidence) (v : Image) (idx : Index) : Bool :=
  match IndexedBoard.inspect e.key.1 e.key.2 e.packet with
  | none => false
  | some a =>
    let h := collect e.key.1 a.rounded a.columns
    (checkOrder e.key.1).isSome && (h.price (top e.key.1) == 0) &&
    links e.key.1 e.key.2 h v (fetch v idx)

theorem gate_ok {v : Image} {qs : List Choice}
    (head : Sparse.header v qs = true)
    (runs : qs.all (Sparse.runOne v (Sparse.start v)) = true) :
    v.verify qs = true := by
  have re := funext (Sparse.run_ok v)
  have st : Sparse.read v (Sparse.start v) = v.get v.start := Sparse.start_ok v
  rw [re] at runs
  unfold Sparse.header at head
  rw [st] at head
  exact Bool.and_eq_true_iff.mpr ⟨head, runs⟩


/-- Apply the same link, numeric and closure theorems as Direct.impossible. -/
theorem impossible (e : Evidence) {v : Image} {idx : Index}
    (idxOK : refresh v idx = idx)
    (board : check e v idx = true)
    (signs : v.verify e.choices = true) : Impossible e.key := by
  unfold check at board
  rw [IndexedBoard.inspect_eq] at board
  cases ha : Direct.inspectDirect e.key.1 e.key.2 e.packet with
  | none => simp [ha] at board
  | some a =>
    simp only [ha, Option.map_some, collect_eq, Bool.and_eq_true, beq_iff_eq,
      Option.isSome_iff_exists] at board
    obtain ⟨⟨⟨s,_⟩,ht⟩,hl⟩ := board
    have link : Link e.key.1 e.key.2 a.charges v := links_ok idxOK hl
    have q := link.tests s.property ht e.choices signs
    have num := a.numeric (s.property.clear ht q)
    intro α R A L g
    exact closed num (admits (rules _ _) a.accept)

#print axioms gate_ok
#print axioms impossible
end NOTTKernel.FastBoard
end

