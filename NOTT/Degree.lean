import NOTT.Transfer

/- Give the count at K degree |K| and the cost degree |K|+1.
   Every difference raises the minimum surviving degree. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

namespace Net
variable (M : Net α) {g h : α} {gs : List α} {x y : State α} {k : Nat}

def Level (k : Nat) (x : State α) :=
  (∀ a, M.size a < k → x.count a=0) ∧
  (∀ a, M.size a+1 < k → x.cost a=0)

theorem level_start (x : State α) : M.Level 0 x :=
  ⟨fun _ h => by omega,fun _ h => by omega⟩

theorem preserve (g : α) (h : M.Level k x) : M.Level k (M.keep g x) := by
  constructor
  · intro a v;simp [keep,h.1 a v]
  · intro a v;simp [keep,h.2 a v]

theorem increase (e : M.Level k x) : M.Level (k+1) (M.strictPart x) := by
  constructor
  · intro b hb
    simp only [strictPart]
    rw [← zero M.keys]
    apply equal
    intro a ha
    rcases M.triangular a ha b with h|h
    · simp [h.1]
    · simp [e.1 a (by omega)]
  · intro b hb
    simp only [strictPart,e.1 b (by omega),Int.mul_zero,Int.zero_add]
    rw [← zero M.keys]
    apply equal
    intro a ha
    rcases M.triangular a ha b with h|h
    · simp [h.1,h.2]
    · simp [e.1 a (by omega),e.2 a (by omega)]

theorem raise (g : α) (e : M.Level k x) : M.Level (k+1) (M.diff g x) :=
  M.increase (M.preserve g e)

theorem stay (g : α) (e : M.Level k x) : M.Level k (M.step g x) := by
  have a := M.preserve g e
  have b := M.raise g e
  constructor
  · intro i h
    simp only [step,join,a.1 i h,b.1 i (by omega),Int.zero_add]
  · intro i h
    simp only [step,join,a.2 i h,b.2 i (by omega),Int.zero_add]

theorem vanish (e : M.Level k x) (h : M.size M.last+1 < k) (gs : List α) :
    M.read gs x=0 := by
  induction gs generalizing x with
  | nil => exact e.2 _ h
  | cons g gs ih => rw [read];exact ih (M.stay g e)

def product : List α → State α → State α
  | [],x => x
  | g::gs,x => product gs (M.diff g x)

theorem degree (e : M.Level k x) (gs : List α) :
    M.Level (k+gs.length) (M.product gs x) := by
  induction gs generalizing x k with
  | nil => exact e
  | cons g gs ih =>
    rw [List.length_cons,show k+(gs.length+1)=k+1+gs.length by omega]
    exact ih (M.raise g e)

theorem truncate (h : M.size M.last+1 < gs.length) (x : State α) (tail : List α) :
    M.read tail (M.product gs x) = 0 :=
  M.vanish (M.degree (M.level_start x) gs) (by omega) tail

/-- Direct finite certificate without storing a polynomial. All nested
    difference words through degree n+1 suffice for unbounded lengths. -/
theorem finite_from (e : M.Level k x)
    (b : ∀ t, M.chain g t → k+t.length ≤ M.size M.last+1 →
      0 ≤ (M.product t x).cost M.last) (h : M.chain g gs) : 0 ≤ M.read gs x := by
  induction gs generalizing x g k with
  | nil =>
    by_cases v : k ≤ M.size M.last+1
    · exact b [] (by trivial) v
    rw [M.vanish e (by omega) []]
    omega
  | cons a t ih =>
    rw [chain] at h
    rw [M.split h.2]
    apply Int.add_nonneg
    · exact ih e b (M.weaken h.1 h.2)
    · apply ih (M.raise a e) _ h.2
      intro w hw n
      exact b (a::w) ⟨h.1,hw⟩ (by simp only [List.length_cons];omega)

theorem finite (x : State α)
    (b : ∀ t, M.chain g t → t.length ≤ M.size M.last+1 →
      0 ≤ (M.product t x).cost M.last) (h : M.chain g gs) : 0 ≤ M.read gs x :=
  M.finite_from (M.level_start x) (fun t p v => b t p (by omega)) h

#print axioms Insertion.Transfer.Net.truncate
#print axioms Insertion.Transfer.Net.finite
end Net
end
end Insertion.Transfer
