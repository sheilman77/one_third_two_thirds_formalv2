module

public import NOTT.KProof.SiteCache

@[expose] public section

/- A finite subtree can be checked in isolation and replayed at any cursor offset
   with any remaining siblings, provided it consumes no whole-step hints.
   All state, depth and root identifiers must agree definitionally. -/
namespace NOTTKernel.Replay2
open Insertion.Gate Sparse
set_option autoImplicit false
set_option maxHeartbeats 4000000

structure Block (v : Image) (j j' : Jobs) (k : Nat) : Prop where
  ok : execute v k j ⟨0,[]⟩ = some (j',⟨k,[]⟩)

variable {v : Image} {j j' j'' : Jobs} {i k l g n y : Nat} {s : Cells}

theorem checked {idx : SiteCache.Index} (valid : SiteCache.refresh v idx = idx)
    (a b : Jobs) (count : Nat)
    (ok : SiteCache.runAt v (SiteCache.fetch v idx) count a ⟨0,[]⟩ = some (b,⟨count,[]⟩)) :
    Block v a b count := by
  rw [SiteCache.fetch_eq valid, SiteCache.run_eq, FilterStep.execute_eq] at ok
  exact ⟨ok⟩

theorem shift (h : execute v k j ⟨i,[]⟩ = some (j',⟨i+k,[]⟩)) (u : Nat) :
    execute v k j ⟨u,[]⟩ = some (j',⟨u+k,[]⟩) := by
  induction k generalizing i j u with
  | zero => simp [execute] at h ⊢; exact h
  | succ k ih =>
    cases hs : step v false j with
    | none => simp [execute, Cursor.next, hs] at h
    | some mid =>
      have hh : execute v k mid ⟨i+1,[]⟩ = some (j',⟨i+1+k,[]⟩) := by
        rw [show i+1+k = i+(k+1) by omega]
        simpa [execute,Cursor.next,hs] using h
      have done := ih hh (u+1)
      rw [show u+1+k = u+(k+1) by omega] at done
      simpa [execute,Cursor.next,hs] using done

theorem atOffset (h : Block v j j' k) (i : Nat) :
    execute v k j ⟨i,[]⟩ = some (j',⟨i+k,[]⟩) :=
  shift (i:=0) (by simpa using h.ok) i

theorem concat (h : Block v j j' k) (t : Block v j' j'' l) : Block v j j'' (k+l) := by
  have go (a : Cursor) (mid : Jobs) (b : Cursor) (m : Nat) (x : Jobs)
      (e : execute v m x a = some (mid,b)) :
      execute v (m+l) x a = execute v l mid b := by
    induction m generalizing x a with
    | zero => simp [execute] at e; rcases e with ⟨rfl,rfl⟩; simp
    | succ m ih =>
      cases hs : step v a.next.1 x with
      | none => simp [execute,hs] at e
      | some z =>
        rw [Nat.succ_add]
        simp only [execute,hs,Option.bind_eq_bind,Option.bind_some] at e ⊢
        exact ih _ _ e
  constructor
  rw [go _ _ _ _ _ h.ok]
  exact atOffset t k

theorem expand_tail (v : Image) (n y : Nat) (s : Cells) (rest tail : Jobs) :
    expand v n y s (rest ++ tail) = (expand v n y s rest).map (· ++ tail) := by
  cases n with
  | zero => rfl
  | succ n =>
    simp only [expand]
    split
    · rfl
    split
    · rfl
    cases kids v y s <;> rfl

theorem step_tail (h : step v false j = some j') (tail : Jobs) :
    step v false (j ++ tail) = some (j' ++ tail) := by
  match j with
  | [] | (_,_,[])::_ => simp [step] at h
  | (n,s,y::ys)::rest =>
    have t := congrArg (Option.map (· ++ tail)) h
    rw [step] at t
    rw [← expand_tail] at t
    cases ys <;> exact t

theorem append (h : Block v j j' k) (tail : Jobs) : Block v (j ++ tail) (j' ++ tail) k := by
  have go (i m : Nat) (x : Jobs) (e : execute v m x ⟨i,[]⟩ = some (j',⟨k,[]⟩)) :
      execute v m (x ++ tail) ⟨i,[]⟩ = some (j' ++ tail,⟨k,[]⟩) := by
    induction m generalizing i x with
    | zero => simp [execute] at e; rcases e with ⟨rfl,rfl⟩; rfl
    | succ m ih =>
      cases hs : step v false x with
      | none => simp [execute,Cursor.next,hs] at e
      | some z =>
        simp [execute,Cursor.next,hs] at e
        simpa [execute,Cursor.next,step_tail hs tail] using ih _ _ e
  exact ⟨go 0 k j h.ok⟩

theorem subtree (h : Block v [(n,s,[y])] [] (k+1)) (ys : List Nat) (tail : Jobs) (i : Nat) :
    Segment v ((n,s,y::ys)::tail) i [] (push n s ys tail) (i+(k+1)) := by
  have t := atOffset (append h (push n s ys tail)) i
  have m : step v false ((n,s,y::ys)::tail) =
      step v false ((n,s,[y])::push n s ys tail) := by rfl
  apply Sparse.segment v _ _ _ _ _ (by simp)
  simpa [execute,Cursor.next,m] using t

#print axioms checked
#print axioms concat
#print axioms subtree
end NOTTKernel.Replay2
