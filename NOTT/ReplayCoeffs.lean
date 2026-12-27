module

public import NOTT.ReplayBase
meta import NOTT.ReplayBase

@[expose] public section

set_option backward.isDefEq.respectTransparency false
/- A sparse evaluator for formal sums. Comparisons include all indices
   of both rows, in particular both kinds of auxiliary coordinates. -/
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

deriving instance Hashable for Field
deriving instance Hashable for Var

abbrev Totals := Std.HashMap Var Int

def lookup (s : Totals) (x : Var) := (s[x]?).getD 0
def insert (s : Totals) (a : Var × Int) : Totals :=
  s.insert a.1 (lookup s a.1+a.2)
def collect (f : Form) : Totals := f.foldl insert ∅

theorem evaluate (x : Var) (f : Form) (s : Totals) :
    lookup (f.foldl insert s) x=lookup s x+atVar f x := by
  induction f generalizing s with
  | nil => simp [atVar,Finite.nil]
  | cons a f ih =>
    rw [List.foldl_cons,ih]
    have b : lookup (insert s a) x=lookup s x+(if x=a.1 then a.2 else 0) := by
      unfold insert lookup
      rw [Std.HashMap.getElem?_insert]
      by_cases e : x=a.1
      · subst x; simp
      · simp [e,Ne.symm e]
    rw [b]
    unfold atVar
    rw [Finite.cons,Int.add_assoc]

theorem get (f : Form) (x : Var) : lookup (collect f) x=atVar f x := by
  rw [collect,evaluate]
  simp [lookup,Std.HashMap.getElem?_empty]

def same (f g : Form) : Bool :=
  let u := collect f
  let v := collect g
  ((f++g).map Prod.fst).all (fun i => decide (lookup u i=lookup v i))

theorem same_iff (f g : Form) : same f g=true ↔ Same f g := by
  simp only [same,List.all_eq_true,decide_eq_true_eq,get,Same]

instance (d : List Nat) (i : Field) : Decidable (i.fits d) := by
  cases i <;> unfold Field.fits <;> infer_instance

def columns (d : List Nat) : List Field :=
  let ns := List.range d.length
  ns.map Field.rank ++ ns.map Field.last ++
  ns.flatMap (fun j => ((List.range j).filter
    (fun i => !(d.getD j 0).testBit i)).map (fun i => Field.inv i j)) ++
  (ideals d).map Field.run

def pack (s : Totals) : Line := ⟨1,⟨lookup s T,fun i => lookup s (.field i)⟩,0⟩

#eval same [(T,1),(H 1,2),(T,1)] [(T,2),(H 1,2)]
#eval same [(T,1),(H 1,2),(T,1)] [(T,2),(H 1,2),(lam 2,1)]
#print axioms Insertion.Rows.Replay.same_iff
end Insertion.Rows.Replay
