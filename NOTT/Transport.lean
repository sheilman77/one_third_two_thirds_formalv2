import NOTT.Reject

/- Transport from a concrete finite table (for example, ideal masks)
   to the semantic state. Only the finite key sums, edge entries,
   projections and final coordinate must match. The two key lists may
   be in different orders. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

variable {β : Type} {M : Net α} {N : Net β} {f : α → β}

structure Transport (M : Net α) (N : Net β) (f : α → β) : Prop where
  once : (M.keys.map f).Nodup
  unique : N.keys.Nodup
  covers : ∀ i, i ∈ M.keys.map f ↔ i ∈ N.keys
  final : f M.last=N.last
  order : ∀ i j, M.le i j ↔ N.le (f i) (f j)
  ways : ∀ i j, M.ways i j=N.ways (f i) (f j)
  pay : ∀ i j, M.pay i j=N.pay (f i) (f j)
  price : ∀ i, M.price i=N.price (f i)

def liftState (f : α → β) (x : State β) : State α :=
  ⟨fun i => x.count (f i),fun i => x.cost (f i)⟩

namespace Transport
variable (u : Transport M N f)
include u

theorem sum (g : β → Int) :
    tally M.keys (fun i => g (f i))=tally N.keys g := by
  rw [←mapped]
  exact Ideals.same_tally u.once u.unique u.covers g

theorem keep (a : α) (x : State β) :
    M.keep a (liftState f x)=liftState f (N.keep (f a) x) := by
  apply ext <;> intro i <;> simp only [Net.keep,liftState,u.order]

theorem strict (x : State β) :
    M.strictPart (liftState f x)=liftState f (N.strictPart x) := by
  apply ext <;> intro i
  · simp only [Net.strictPart,liftState,u.ways]
    exact u.sum (fun j => N.ways j (f i)*x.count j)
  · simp only [Net.strictPart,liftState,u.price,u.ways,u.pay]
    rw [u.sum (fun j => N.ways j (f i)*x.cost j+N.pay j (f i)*x.count j)]

theorem step (a : α) (x : State β) :
    M.step a (liftState f x)=liftState f (N.step (f a) x) := by
  simp only [Net.step,Net.diff,u.keep,u.strict]
  rfl

theorem read (w : List α) (x : State β) :
    M.read w (liftState f x)=N.read (w.map f) x := by
  induction w generalizing x with
  | nil => simp only [List.map_nil,Net.read,liftState,u.final]
  | cons a w ih => rw [Net.read,u.step,ih,List.map_cons,Net.read]

theorem chain {a : α} {w : List α} (h : M.chain a w) : N.chain (f a) (w.map f) := by
  induction w generalizing a with
  | nil => trivial
  | cons i w ih =>
    rw [Net.chain] at h
    exact ⟨(u.order _ _).mp h.1,ih h.2⟩

theorem pull {a : α} {x : State β} (h : N.Safe (f a) x) :
    M.Safe a (liftState f x) := by
  intro w t
  rw [u.read]
  exact h _ (u.chain t)

theorem witness {a : α} {x : State β} {v : State α}
    (e : v=liftState f x) (g : N.Graded) (h : Score.Check.Witness N (f a) x) :
    M.Safe a v := by
  rw [e]
  exact u.pull (Score.Check.sound g h)

#print axioms Insertion.Transfer.Transport.witness
end Transport
end
end Insertion.Transfer
