module
public import NOTT.KProof.Natural

@[expose] public section
noncomputable section
namespace NOTTKernel.Natural
open Insertion.Gate Sparse SiteCache
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

/-- Indexed version of the original two passes over the board. -/
def solveAt (f : Reader) (fn : Nat → State → Val) : State :=
  List.rec (motive := fun _ => State → State) (fun t => t)
    (fun y _ next t => next (((f y).pos,fn y t)::t)) (f 0).above []

def fillAt (v : Image) (f : Reader) (y : Nat) (t : State) : Val :=
  sumAux v f true 0 [] t (f y).pred
    (bif Nat.beq y 0 then ⟨1,pos v.root,neg v.root⟩ else zero)

def bonusAt (v : Image) (f : Reader) (s : State) (y : Nat) : Val :=
  let p := rd v f s y
  let q := (f y).bonus
  ⟨p.n,Nat.add p.p (Nat.mul (pos q) p.n),Nat.add p.m (Nat.mul (neg q) p.n)⟩

def initialAt (v : Image) (f : Reader) : Cells :=
  let s := solveAt f (fillAt v f)
  dec (solveAt f (fun y _ => bonusAt v f s y))

theorem solveAt_eq (v : Image) (fn : Nat → State → Val) (F : Nat → Cells → Pair)
    (h : ∀ y t, val (fn y t) = F y (dec t)) :
    dec (solveAt v.atKey fn) = solve v 0 F := by
  have aux (ys : List Nat) (s : State) :
      dec (List.rec (motive := fun _ => State → State) (fun t => t)
        (fun y _ next t => next (((v.atKey y).pos,fn y t)::t)) ys s) =
      ys.foldl (fun t y => (v.loc y,F y t)::t) (dec s) := by
    induction ys generalizing s with
    | nil => rfl
    | cons y ys ih =>
      rw [List.foldl_cons,← h]
      exact ih (((v.atKey y).pos,fn y s)::s)
  exact aux _ []

theorem fillAt_eq (v : Image) (y : Nat) (t : State) :
    val (fillAt v v.atKey y t) = fill v y (dec t) := by
  unfold fillAt fill
  rw [sum_eq]
  have e : val (bif Nat.beq y 0 then ⟨1,pos v.root,neg v.root⟩ else zero) =
      (if y == 0 then (1,v.root) else (0,0)) := by
    simp only [Bool.cond_eq_ite,Nat.beq_eq,beq_iff_eq]
    split
    · simp only [val_eq,int_eq]; rfl
    · rfl
  rw [e]
  rfl

theorem bonusAt_eq (v : Image) (s : State) (y : Nat) :
    val (bonusAt v v.atKey s y) =
      let p := read v (dec s) y
      (p.1,p.2+(v.atKey y).bonus*p.1) := by
  have e := seed_eq true (rd v v.atKey s y) (v.atKey y).bonus
  rw [rd_eq] at e
  exact e

theorem initialAt_eq (v : Image) : initialAt v v.atKey = start v := by
  unfold initialAt start
  dsimp only
  rw [← solveAt_eq v _ _ (fillAt_eq v)]
  exact solveAt_eq v _ _ (fun y _ => bonusAt_eq v _ y)

theorem start_eq {v : Image} {idx : Index} {s : Cells}
    (indexOK : refresh v idx = idx)
    (ok : initialAt v (fetchQuick v idx) = s) : start v = s := by
  rw [fetchQuick_eq indexOK,initialAt_eq] at ok
  exact ok

def startRoot (v : Image) (f : Reader) (s : Cells) (g : Nat) : Option Jobs :=
  (expandAt v f 128 g (nextCells v f true g (s.map ofCell)) []).map decStack

theorem root {v : Image} {idx : Index} {s : Cells} {g : Nat} {j : Jobs}
    (indexOK : refresh v idx = idx) (startEq : start v = s)
    (initial : validCells s = true)
    (ok : startRoot v (fetchQuick v idx) s g = some j) : beginGate v g = some j := by
  rw [startRoot,fetchQuick_eq indexOK,expand_eq,nextCells_eq,initCells initial,
    SiteCache.expand_eq,← startEq] at ok
  change expand v 128 g (FilterStep.advanceFast v true g (start v)) [] = some j at ok
  rw [FilterStep.advance_eq] at ok
  exact ok

def enoughAt (v : Image) (f : Reader) (paid : Bool) : Bool :=
  (f v.last).budget paid == 0 && every (fun y =>
    every (fun e : Nat × Int => decide
      ((f e.1).budget paid ≤ e.2 + (f y).budget paid)) (f y).pred) v.keys

def validRestAt (v : Image) (f : Reader) : Bool :=
  ((f v.last).rest == 0 && (enoughAt v f true || enoughAt v f false)) &&
    (!v.merge || every (fun y => decide (0 ≤ (f y).price)) v.keys)

def headerAt (v : Image) (f : Reader) (s : Cells) (qs : List Choice) : Bool :=
  validRestAt v f && 0 ≤ (readAt v f s v.last).2 && qs.map Choice.gate == v.gates

theorem header {v : Image} {idx : Index} {s : Cells} {qs : List Choice}
    (indexOK : refresh v idx = idx) (startEq : start v = s)
    (ok : headerAt v (fetchQuick v idx) s qs = true) : Sparse.header v qs = true := by
  rw [fetchQuick_eq indexOK,← startEq] at ok
  simp only [headerAt,validRestAt,enoughAt,e_eq] at ok
  exact ok

#print axioms start_eq
#print axioms root
#print axioms header
end NOTTKernel.Natural
end
