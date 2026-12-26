module

public import NOTT.KProof.Freeze

@[expose] public section

/- A checkpoint is the remaining depth-first traversal. A frame holds the
   shared parent state, child fuel and not-yet-visited siblings. -/
namespace NOTTKernel.Sparse
open Insertion.Gate
set_option autoImplicit false
set_option maxHeartbeats 4000000

abbrev Jobs := List (Nat × Cells × List Nat)

def push (n : Nat) (s : Cells) (ys : List Nat) (rest : Jobs) : Jobs :=
  match ys with
  | [] => rest
  | y::ys => (n,s,y::ys)::rest

def expand (v : Image) : Nat → Nat → Cells → Jobs → Option Jobs
  | 0,_,_,_ => none
  | n+1,g,s,rest =>
    if (read v s v.last).2 < 0 then none
    else if still v g s then some rest
    else some (push n s (kids v g s) rest)

def beginGate (v : Image) (g : Nat) : Option Jobs :=
  expand v 128 g (advance v true g (start v)) []

def step (v : Image) (b : Bool) : Jobs → Option Jobs
  | (n,s,y::ys)::rest => expand v n y (advance v b y s) (push n s ys rest)
  | _ => none

def execute (v : Image) : Nat → Jobs → Cursor → Option (Jobs × Cursor)
  | 0,j,a => some (j,a)
  | k+1,j,a => do
    let q := a.next
    let j' ← step v q.1 j
    execute v k j' q.2

/-- Meaning of the pending frames in the original recursive traversal. -/
def finish (v : Image) : Jobs → Cursor → Option Cursor
  | [],a => some a
  | (n,s,ys)::rest,a =>
    (ys.foldlM (visit v s (test v n)) a).bind (finish v rest)

variable {v : Image} {j j' j'' : Jobs} {i k l g : Nat} {a : Cursor} {xs ys : List Nat}

theorem push_ok (v : Image) (n : Nat) (s : Cells) (ys : List Nat) (rest : Jobs) (a : Cursor) :
    finish v (push n s ys rest) a =
      (ys.foldlM (visit v s (test v n)) a).bind (finish v rest) := by
  cases ys <;> rfl

theorem expand_ok {n : Nat} {s : Cells} (h : expand v n g s j = some j') (a : Cursor) :
    (test v n g s a).bind (finish v j) = finish v j' a := by
  cases n with
  | zero => simp [expand] at h
  | succ n =>
    rw [test]
    rw [expand] at h
    split at h
    · contradiction
    · rename_i nn
      rw [if_neg nn]
      split at h
      · rename_i st
        rw [if_pos st]
        cases h
        rfl
      · rename_i st
        rw [if_neg st]
        cases h
        exact (push_ok _ _ _ _ _ _).symm

theorem step_ok (h : step v a.next.1 j = some j') :
    finish v j a = finish v j' a.next.2 := by
  match j with
  | [] => simp [step] at h
  | (_,_,[])::_ => simp [step] at h
  | (n,s,y::ys)::rest =>
    rw [finish, List.foldlM_cons]
    rw [step] at h
    rw [← expand_ok h a.next.2]
    change ((visit v s (test v n) a y).bind
      (fun b => ys.foldlM (visit v s (test v n)) b)).bind (finish v rest) =
        (visit v s (test v n) a y).bind (finish v (push n s ys rest))
    cases visit v s (test v n) a y with
    | none => rfl
    | some b => exact (push_ok _ _ _ _ _ _).symm

def extend (a : Cursor) (tail : List Nat) : Cursor := ⟨a.used,a.steps ++ tail⟩

theorem next_used (a : Cursor) : a.next.2.used = a.used + 1 := by
  cases a with
  | mk u s =>
    cases s <;> simp [Cursor.next]
    split <;> rfl

theorem next_extend (a : Cursor) (tail : List Nat) (h : ∀ x ∈ tail, a.used+1 < x) :
    (extend a tail).next = (a.next.1,extend a.next.2 tail) := by
  rcases a with ⟨u, _ | ⟨x,xs⟩⟩
  · cases tail with
    | nil => rfl
    | cons y ys =>
      have e : y ≠ u+1 := Nat.ne_of_gt (h y (by simp))
      simp [extend,Cursor.next,e]
  · simp [extend,Cursor.next]
    split <;> rfl

/-- An execution on a local list is unchanged by later, strictly larger positions. -/
theorem execute_ok {b : Cursor} (h : execute v k j a = some (j',b))
    (tail : List Nat) (ht : ∀ x ∈ tail, a.used+k < x) :
    finish v j (extend a tail) = finish v j' (extend b tail) := by
  induction k generalizing j a with
  | zero =>
    simp [execute] at h
    rcases h with ⟨rfl,rfl⟩
    rfl
  | succ k ih =>
    have e := next_extend a tail (by intro x hx; specialize ht x hx; omega)
    cases hs : step v a.next.1 j with
    | none => simp [execute,hs] at h
    | some mid =>
      have hh : execute v k mid a.next.2 = some (j',b) := by simpa [execute,hs] using h
      have ss : step v (extend a tail).next.1 j = some mid := by rw [e]; exact hs
      rw [step_ok ss,e]
      apply ih hh
      intro x hx
      rw [next_used]
      specialize ht x hx
      omega

/-- The two endpoint jobs and both cursor offsets must agree at a join. -/
structure Segment (v : Image) (j : Jobs) (i : Nat) (xs : List Nat) (j' : Jobs) (k : Nat) : Prop where
  mono : i ≤ k
  lower : ∀ x ∈ xs, i < x
  sound : ∀ tail : List Nat, (∀ x ∈ tail, k < x) →
    finish v j ⟨i,xs ++ tail⟩ = finish v j' ⟨k,tail⟩

deriving instance DecidableEq for Cursor

theorem segment (v : Image) (j : Jobs) (i : Nat) (xs : List Nat) (j' : Jobs) (count : Nat)
    (lower : xs.all (fun x => decide (i < x)) = true)
    (ok : execute v count j ⟨i,xs⟩ = some (j',⟨i+count,[]⟩)) :
    Segment v j i xs j' (i+count) := by
  refine ⟨Nat.le_add_right _ _, ?_, ?_⟩
  · intro x hx
    exact of_decide_eq_true (List.all_eq_true.mp lower x hx)
  · intro tail ht
    exact execute_ok ok tail ht

theorem join (h : Segment v j i xs j' k) (h' : Segment v j' k ys j'' l) :
    Segment v j i (xs ++ ys) j'' l := by
  refine ⟨Nat.le_trans h.mono h'.mono, ?_, ?_⟩
  · intro x hx
    rcases List.mem_append.mp hx with m | m
    · exact h.lower x m
    · exact Nat.lt_of_le_of_lt h.mono (h'.lower x m)
  · intro tail ht
    rw [List.append_assoc, h.sound, h'.sound tail ht]
    intro x hx
    rcases List.mem_append.mp hx with m | m
    · exact h'.lower x m
    · exact Nat.lt_of_le_of_lt h'.mono (ht x m)

theorem close (v : Image) (g : Nat) {j : Jobs} {xs : List Nat} {k : Nat}
    (root : beginGate v g = some j) (h : Segment v j 0 xs [] k) :
    [Choice.mk g k xs].all (runOne v (start v)) = true := by
  have e := h.sound [] (by simp)
  rw [List.append_nil] at e
  have t := expand_ok root (⟨0,xs⟩ : Cursor)
  rw [e] at t
  change (test v 128 g (advance v true g (start v)) ⟨0,xs⟩).bind (finish v []) =
    some ⟨k,[]⟩ at t
  cases eq : test v 128 g (advance v true g (start v)) ⟨0,xs⟩ with
  | none => simp [eq] at t
  | some b =>
    rw [eq] at t
    have eb : b = ⟨k,[]⟩ := Option.some.inj t
    subst b
    simp [runOne,eq]

#print axioms close
#print axioms segment
#print axioms join
end NOTTKernel.Sparse
