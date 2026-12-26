module

public import NOTT.KProof.Compact

@[expose] public section

/- A predecessor outside the active cone cannot contribute to this sum if
   none of the new writes uses its position. Test positions as well as keys
   so the proof also holds on images with duplicate slots. -/
namespace NOTTKernel.FilterStep
open Insertion.Gate Sparse
set_option autoImplicit false
set_option maxHeartbeats 4000000

def needed (v : Image) (g z : Nat) : Bool :=
  below g z || (v.cone g).any fun y => v.loc z == v.loc y

def Writes (v : Image) (g : Nat) (t : Cells) : Prop :=
  ∀ z, needed v g z = false → t.lookup (v.loc z) = none

variable {v : Image} {g y : Nat} {s t : Cells}

theorem writes_cons (w : Writes v g t) (hy : y ∈ v.cone g) (p : Pair) :
    Writes v g ((v.loc y,p)::t) := by
  intro z h
  have ne : v.loc z ≠ v.loc y := by
    intro e
    have m : (v.cone g).any (fun a => v.loc z == v.loc a) = true :=
      List.any_eq_true.mpr ⟨y,hy,beq_iff_eq.mpr e⟩
    simp [needed,m] at h
  simp [List.lookup_cons, beq_eq_false_iff_ne.mpr ne, w z h]

def thin (v : Image) (g y : Nat) :=
  (v.atKey y).pred.filter fun a => needed v g a.1

def changeAt (v : Image) (whole : Bool) (g : Nat) (s : Cells) (y : Nat) (t : Cells) : Pair :=
  (thin v g y).foldl (fun u e => add u (old v whole g s e.1 (read v t e.1)) e.2)
    (seed whole (read v s y) (v.atKey y).price)

theorem changeAt_eq (w : Writes v g t) (b : Bool) (s : Cells) (y : Nat) :
    changeAt v b g s y t = adjust v b g s y t := by
  let f := fun (u : Pair) (e : Nat × Int) => add u (old v b g s e.1 (read v t e.1)) e.2
  suffices ∀ (es : List (Nat × Int)) (a : Pair),
      (es.filter (fun e => needed v g e.1)).foldl f a = es.foldl f a
    from this (v.atKey y).pred _
  intro es
  induction es with
  | nil => intro a; rfl
  | cons e es ih =>
    intro a
    rw [List.filter_cons, List.foldl_cons]
    cases h : needed v g e.1 with
    | true => simp [ih]
    | false =>
      have e0 : below g e.1 = false := (Bool.or_eq_false_iff.mp h).1
      have r : read v t e.1 = (0,0) := by simp [Sparse.read,w _ h]
      have eq : f a e = a := by simp [f,old,e0,r,add]
      simp [ih,eq]

def advanceFast (v : Image) (b : Bool) (g : Nat) (s : Cells) :=
  solve v g (changeAt v b g s)

theorem advance_eq (v : Image) (b : Bool) (g : Nat) (s : Cells) :
    advanceFast v b g s = advance v b g s := by
  have loop (xs : List Nat) (hx : ∀ x ∈ xs, x ∈ v.cone g) (t : Cells) (w : Writes v g t) :
      xs.foldl (fun a y => (v.loc y,changeAt v b g s y a)::a) t =
      xs.foldl (fun a y => (v.loc y,adjust v b g s y a)::a) t := by
    induction xs generalizing t with
    | nil => rfl
    | cons x xs ih =>
      rw [List.foldl_cons,List.foldl_cons,changeAt_eq w]
      exact ih (fun y hy => hx y (List.mem_cons_of_mem _ hy)) _
        (writes_cons w (hx x (List.mem_cons_self ..)) _)
  exact loop _ (fun _ h => h) [] (by intro z h; rfl)

def stepFast (v : Image) (b : Bool) : Jobs → Option Jobs
  | (n,s,y::ys)::rest => expand v n y (advanceFast v b y s) (push n s ys rest)
  | _ => none

theorem step_eq (v : Image) (b : Bool) (j : Jobs) : stepFast v b j = step v b j := by
  match j with
  | [] => rfl
  | (_,_,[])::_ => rfl
  | (_,_,_::_)::_ => simp only [stepFast,step,advance_eq]

def executeFast (v : Image) : Nat → Jobs → Cursor → Option (Jobs × Cursor)
  | 0,j,a => some (j,a)
  | k+1,j,a => do
    let q := a.next
    let j' ← stepFast v q.1 j
    executeFast v k j' q.2

theorem execute_eq (v : Image) (k : Nat) (j : Jobs) (a : Cursor) :
    executeFast v k j a = execute v k j a := by
  induction k generalizing j a with
  | zero => rfl
  | succ k ih => simp only [executeFast, execute, step_eq, ih]

theorem segment (v : Image) (j : Jobs) (i : Nat) (xs : List Nat) (j' : Jobs) (count : Nat)
    (lower : xs.all (fun x => decide (i < x)) = true)
    (ok : executeFast v count j ⟨i,xs⟩ = some (j',⟨i+count,[]⟩)) :
    Segment v j i xs j' (i+count) :=
  Sparse.segment v j i xs j' count lower ((execute_eq ..).symm.trans ok)

#print axioms advance_eq
#print axioms segment
end NOTTKernel.FilterStep
