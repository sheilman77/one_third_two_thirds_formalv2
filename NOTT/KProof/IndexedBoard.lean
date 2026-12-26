module

public import NOTT.KProof.BoardLink

@[expose] public section

/- Route coefficients by a few bits of their variable names. Every bucket
   still uses exact equality, so collisions cannot affect a coefficient. -/
namespace NOTTKernel.IndexedBoard
open Insertion Insertion.Tree Insertion.Rows Insertion.Rows.Graph Insertion.Rows.Replay
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 32000

def tag : Var → Nat
  | .total => 0
  | .field (.rank i) => 1+i
  | .field (.last i) => 12+i
  | .field (.inv i j) => 23+i+11*j
  | .field (.run z) => 147+z
  | .start z => 29+z
  | .stop z => 62+z

theorem pick (f : Form) (x : Var) (p : Var → Bool) (h : p x = true) :
    atVar (f.filter fun a => p a.1) x = atVar f x := by
  unfold atVar
  induction f with
  | nil => rfl
  | cons a l ih =>
    rw [List.filter_cons, Finite.cons]
    split
    · rw [Finite.cons, ih]
    · rename_i no
      have ne : x ≠ a.1 := fun e => no (e ▸ h)
      rw [if_neg ne, Int.zero_add, ih]

def side (k : Nat) (x : Var) : Bool := (tag x).testBit k

def index : Nat → Form → Var → Int
  | 0, f => atVar f
  | k+1, f =>
    let left := index k (f.filter fun a => side k a.1)
    let right := index k (f.filter fun a => !(side k a.1))
    fun x => if side k x then left x else right x

theorem index_eq (n : Nat) (f : Form) : index n f = atVar f := by
  induction n generalizing f with
  | zero => rfl
  | succ k ih =>
    funext x
    simp only [index, ih]
    split
    · exact pick f x (side k) (by assumption)
    · exact pick f x (fun y => !(side k y)) (by simp_all)

def line (f : Form) : Line :=
  let get := index 7 f
  ⟨1,⟨get .total,fun i => get (.field i)⟩,0⟩

theorem line_eq (f : Form) : line f = Direct.simpleLine f := by
  simp only [line, index_eq]
  rfl

def equalForm (f g : Form) : Bool :=
  let a := index 7 f
  let b := index 7 g
  ((f++g).map Prod.fst).all fun i => a i == b i

theorem equal_iff (f g : Form) : equalForm f g = true ↔ Same f g := by
  simp only [equalForm, index_eq, List.all_eq_true, beq_iff_eq, Same]

def inspect (d : List Nat) (r : Nat) (p : Packet) : Option Sheet := do
  let b ← Direct.readParts d r p
  let g := mix (terms b)
  let y := line g
  let cols := columns d
  if (0:Int)<↑p.denom ∧ (0:Int)<↑p.slack ∧ (∀ f ∈ cols, f.fits d) ∧
      equalForm (checkedRow cols y) g = true then
    some ⟨cols,[y],↑p.denom,↑p.slack⟩
  else none

theorem inspect_eq (d : List Nat) (r : Nat) (p : Packet) :
    inspect d r p = (Direct.inspectDirect d r p).map Approved.sheet := by
  unfold inspect Direct.inspectDirect
  cases h : Direct.readParts d r p with
  | none => rfl
  | some b =>
    simp only [Option.bind_eq_bind, Option.bind_some, line_eq, equal_iff]
    split <;> simp_all

def validate (e : Evidence) (wire : List Int) (v : Gate.Image) : Bool :=
  match inspect e.key.1 e.key.2 e.packet with
  | none => false
  | some a =>
    let h := fees e.key.1 a.rounded a.columns
    (checkOrder e.key.1).isSome &&
    (h.price (top e.key.1) == 0) &&
    (Graph.view e.key.1 e.key.2 h == wire) &&
    (testLink e.key.1 e.key.2 h v).isSome

theorem validate_eq (e : Evidence) (wire : List Int) (v : Gate.Image) :
    validate e wire v = Sparse.validateBoard e wire v := by
  unfold validate Sparse.validateBoard
  rw [inspect_eq]
  cases Direct.inspectDirect e.key.1 e.key.2 e.packet <;> rfl

theorem board_ok {e : Evidence} {wire : List Int} {v : Gate.Image}
    (graph : Gate.build wire = some v)
    (h : validate e wire v = true) : matchesBoard e wire = true :=
  Sparse.board_ok graph ((validate_eq e wire v).symm.trans h)

#print axioms validate_eq
#print axioms board_ok
end NOTTKernel.IndexedBoard
