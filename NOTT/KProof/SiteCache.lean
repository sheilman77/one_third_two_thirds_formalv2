module

public import NOTT.KProof.FilterStep

@[expose] public section

/- Replace repeated reads of a sparse array of sites with a small tree of
   its used entries. A miss always falls back to the original image. The
   correctness argument does not require sorted, distinct, or complete keys. -/
namespace NOTTKernel.SiteCache
open Insertion.Gate Sparse
set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 64000

inductive Index where
  | empty
  | node (key : Nat) (value : Site) (left right : Index)

def refresh (v : Image) : Index → Index
  | .empty => .empty
  | .node k _ l r => .node k (v.atKey k) (refresh v l) (refresh v r)

def fetch (v : Image) : Index → Nat → Site
  | .empty, x => v.atKey x
  | .node k a l r, x =>
    if x == k then a else if x < k then fetch v l x else fetch v r x

theorem fetch_refresh (v : Image) (idx : Index) (x : Nat) :
    fetch v (refresh v idx) x = v.atKey x := by
  induction idx with
  | empty => rfl
  | node k a l r hl hr =>
    simp only [refresh, fetch, hl, hr, beq_iff_eq]
    split
    · subst x; rfl
    · simp

theorem fetch_eq {v : Image} {idx : Index} (ok : refresh v idx = idx) :
    fetch v idx = v.atKey := by
  funext x
  exact (congrArg (fun t => fetch v t x) ok).symm.trans (fetch_refresh v idx x)

abbrev Reader := Nat → Site

def readAt (v : Image) (f : Reader) (s : Cells) (y : Nat) : Pair :=
  let i := (f y).pos
  if i < v.size then (s.lookup i).getD (0,0) else (0,0)

def neededAt (f : Reader) (g z : Nat) : Bool :=
  below g z || (f g).above.any fun y => (f z).pos == (f y).pos

def oldAt (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : Cells) (z : Nat) (b : Pair) : Pair :=
  if whole || !below g z then b else
    let x := readAt v f s z
    (x.1+b.1,x.2+b.2)

def change (v : Image) (f : Reader) (whole : Bool) (g : Nat) (s : Cells) (y : Nat) (t : Cells) : Pair :=
  ((f y).pred.filter fun a => neededAt f g a.1).foldl
    (fun u e => add u (oldAt v f whole g s e.1 (readAt v f t e.1)) e.2)
    (seed whole (readAt v f s y) (f y).price)

def nextCells (v : Image) (f : Reader) (b : Bool) (g : Nat) (s : Cells) : Cells :=
  (f g).above.foldl (fun a y => ((f y).pos, change v f b g s y a)::a) []

def badAt (v : Image) (f : Reader) (s : Cells) (y : Nat) : Bool :=
  let a := f y
  let p := readAt v f s y
  a.price < 0 || p.1 < 0 || p.2 + a.rest*p.1 < 0

def children (v : Image) (f : Reader) (g : Nat) (s : Cells) : List Nat :=
  let c := (f g).above
  let b := c.filter (badAt v f s)
  if b.isEmpty then [] else
    c.filter fun y => y != v.last && b.any (fun z => below y z)

def expandAt (v : Image) (f : Reader) : Nat → Nat → Cells → Jobs → Option Jobs
  | 0,_,_,_ => none
  | n+1,g,s,rest =>
    if (readAt v f s v.last).2 < 0 then none
    else if (f g).above.all (fun y => y==v.last || (readAt v f s y == (0,0))) then some rest
    else some (push n s (children v f g s) rest)

def stepAt (v : Image) (f : Reader) (b : Bool) : Jobs → Option Jobs
  | (n,s,y::ys)::rest => expandAt v f n y (nextCells v f b y s) (push n s ys rest)
  | _ => none

def runAt (v : Image) (f : Reader) : Nat → Jobs → Cursor → Option (Jobs × Cursor)
  | 0,j,a => some (j,a)
  | k+1,j,a => do
    let q := a.next
    let j' ← stepAt v f q.1 j
    runAt v f k j' q.2

theorem expand_eq (v : Image) (n y : Nat) (s : Cells) (rest : Jobs) :
    expandAt v v.atKey n y s rest = expand v n y s rest := by
  cases n <;> rfl

theorem step_eq (v : Image) (b : Bool) (j : Jobs) :
    stepAt v v.atKey b j = FilterStep.stepFast v b j := by
  match j with
  | [] => rfl
  | (_,_,[])::_ => rfl
  | (_,_,_::_)::_ => exact expand_eq _ _ _ _ _

theorem run_eq (v : Image) (k : Nat) (j : Jobs) (a : Cursor) :
    runAt v v.atKey k j a = FilterStep.executeFast v k j a := by
  induction k generalizing j a with
  | zero => rfl
  | succ k ih => simp only [runAt, FilterStep.executeFast, step_eq, ih]

theorem segment {v : Image} {idx : Index} (valid : refresh v idx = idx)
    (j : Jobs) (i : Nat) (xs : List Nat) (j' : Jobs) (count : Nat)
    (lower : xs.all (fun x => decide (i < x)) = true)
    (ok : runAt v (fetch v idx) count j ⟨i,xs⟩ = some (j',⟨i+count,[]⟩)) :
    Segment v j i xs j' (i+count) := by
  rw [fetch_eq valid, run_eq] at ok
  exact FilterStep.segment v j i xs j' count lower ok

#print axioms fetch_eq
#print axioms segment
end NOTTKernel.SiteCache
