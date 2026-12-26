import NOTT.LastBound
import NOTT.Proposition

/- First-choice probabilities after an arbitrary legal prefix, in
   counts of completions. U denotes the set of remaining labels. -/
namespace Insertion.Ideals
open Rank Finite Classical
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {U V H : α → Prop} {a b t : α}

variable {K : Nat} {L : List (α → Int)}

open Rank.One Ranked
variable {g : Nat → α} {i : Nat}

noncomputable def remaining (R : α → α → Prop) (A : List α) (K : Nat)
    (L : List (α → Int)) := number (rev R) A (dual K L)

def preds (R : α → α → Prop) (x : α) := fun y => R y x

def Available (R : α → α → Prop) (U : α → Prop) (x : α) :=
  U x ∧ ∀ y, U y → ¬R y x

theorem card_mono (s : Sub H U) (A : List α) : (↑(card A H):Int) ≤ ↑(card A U) := by
  rw [card_eq,card_eq]
  apply Finite.mono
  intro x _
  by_cases v : H x
  · rw [if_pos v,if_pos (s x v)];omega
  rw [if_neg v];split <;> decide

theorem before (o : Strict R) (w : Roster A) {f : α → Int} (d : Listing R (↑K) f) (a : α) :
    (↑(Ideals.card A (preds R a)):Int) ≤ bottom R f a := by
  let X := window o (ι:=id) d a
  rw [X.lower.eq]
  have b : X.lo ≤ ↑K := by have := X.width;have := X.upper.ceiling;omega
  have z := X.lower.floor
  by_cases h : X.lo=0
  · have y : ∀ t, ¬preds R a t := by
      intro t r
      have := X.lower.bounds t r
      have := d.bound t
      omega
    rw [card_eq]
    simp only [y,if_false,Finite.zero];omega
  let j := (X.lo-1).toNat
  have f1 : j<K := by unfold j;omega
  have q : Sub (preds R a) (Prefix.cut f j) := by
    intro t r
    have := X.lower.bounds t r
    unfold Prefix.cut j;omega
  have r := card_mono q A
  rw [cut_card w d f1] at r
  unfold j at r
  omega

namespace World
variable (w : World R A K L)
include w

theorem dual_world : World (rev R) A K (dual K L) :=
  ⟨Ranked.strict w.strict,w.roster,w.size,Ranked.all w.lists⟩

theorem wait_dual (a : α) : W (rev R) (dual K L) a=W R L a := by
  have s : Enumerates R (↑K-1+1) L := by rw [Int.sub_add_cancel];exact w.lists
  have t := Flow.reverse_wait w.strict s a id
  rw [Int.sub_add_cancel] at t
  unfold W
  rw [dual,mapped]
  apply Eq.trans _ t.symm
  apply equal;intro f hf
  exact backward w.strict ((w.lists.exactList _).mp hf) a

/-- pi_a(U) >= 1/(2h_a-M_a-1), where the paper uses one-based h. -/
theorem first_choice (d : Below (rev R) U) (p : Available R U a) :
    ↑L.length*remaining R A K L U ≤
      (mean L a+W R L a)*remaining R A K L (drop U a) := by
  have e := w.dual_world.last_bound (a:=a) d p
  rw [reverse_mean,len,w.wait_dual,Int.sub_sub_self] at e
  exact e

theorem increasing (d : Below (rev R) U) (e : Below (rev R) H)
    (s : Sub H U) (k : H a) (p : Available R U a) :
    remaining R A K L H*remaining R A K L (drop U a) ≤
      remaining R A K L U*remaining R A K L (drop H a) := by
  have q : Peak (rev R) H a := ⟨k,fun y v => p.2 y (s y v)⟩
  have t := w.dual_world.counter.monotone d e s k
  rw [active (show Peak (rev R) U a from p),active q] at t
  exact t

theorem average (a : α) :
    mean L a+W R L a ≤ 2*mean L a+↑L.length-↑(Ideals.card A (preds R a))*↑L.length := by
  have h : tally L (fun _ => (↑(Ideals.card A (preds R a)):Int)) ≤
      tally L (fun f => bottom R f a) :=
    Finite.mono (fun f hf => before w.strict w.roster ((w.lists.exactList _).mp hf) a)
  rw [const,Int.mul_comm] at h
  simp only [W,Rank.wait,mean]
  rw [plus _ (fun f => f a-bottom R f a) (fun _ => 1),minus,const,Int.mul_one]
  omega

/-- The paper's c_i with mean-label i+1. This form is ready to
    multiply into an integer score. -/
theorem coefficient (c : Profile R K L g) (v : i<K)
    (d : Below (rev R) U) (p : Available R U (g i)) :
    100*remaining R A K L U ≤
    (200*↑i+372-100*↑(Ideals.card A (preds R (g i))))*remaining R A K L (drop U (g i)) := by
  have b := (c.bounds v).1.2
  unfold error at b
  have q := w.average (g i)
  have t : 100*(mean L (g i)+W R L (g i)) ≤
      ↑L.length*(200*↑i+372-100*↑(Ideals.card A (preds R (g i)))) := by
    rw [Int.mul_sub,Int.mul_add (↑L.length:Int),Int.mul_left_comm (↑L.length:Int) 200,Int.mul_left_comm (↑L.length:Int) 100,
      Int.mul_comm (↑L.length:Int) (↑i),Int.mul_comm (↑L.length:Int) (↑(Ideals.card A (preds R (g i)))),
      Int.mul_comm (↑L.length:Int) 372]
    omega
  have y := Int.mul_le_mul_of_nonneg_left (w.first_choice d p) (show (0:Int) ≤ 100 by decide)
  have z : 0 < remaining R A K L (drop U (g i)) := w.dual_world.pos (below_drop d p)
  have h := Int.mul_le_mul_of_nonneg_right t (Int.le_of_lt z)
  apply Int.le_of_mul_le_mul_left _ c.hyp.size
  rw [Int.mul_left_comm,←Int.mul_assoc (↑L.length:Int)]
  rw [←Int.mul_assoc 100 (mean L (g i)+W R L (g i))] at y
  exact Int.le_trans y h

#print axioms Insertion.Ideals.World.first_choice
#print axioms Insertion.Ideals.World.increasing
#print axioms Insertion.Ideals.World.coefficient
end World
end Insertion.Ideals
