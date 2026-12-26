import NOTT.FiniteMean

/- Section 3. Sparse transition matrices in count and total-score
   coordinates. 'ways' and 'pay' are the strict entries of the free
   slot, including one exterior charge per path in 'pay'. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

structure State (α : Type) where
  count : α → Int
  cost : α → Int

def join (x y : State α) : State α :=
  ⟨fun a => x.count a+y.count a,fun a => x.cost a+y.cost a⟩

theorem ext {x y : State α} (c : ∀ a, x.count a=y.count a) (f : ∀ a, x.cost a=y.cost a) :
    x=y := by
  cases x;cases y
  simp only [State.mk.injEq]
  exact ⟨funext c,funext f⟩

structure Net (α : Type) where
  keys : List α
  last : α
  le : α → α → Prop
  refl : ∀ a, le a a
  trans : ∀ {a b c}, le a b → le b c → le a c
  final : ∀ a, le a last
  size : α → Nat
  bound : ∀ a, size a ≤ size last
  ways : α → α → Int
  pay : α → α → Int
  price : α → Int
  triangular : ∀ a ∈ keys, ∀ b, ways a b=0 ∧ pay a b=0 ∨ (le a b ∧ size a < size b)
  counts : ∀ a ∈ keys, ∀ b, 0 ≤ ways a b

namespace Net
variable (M : Net α)

def keep (g : α) (x : State α) : State α :=
  ⟨fun a => if M.le g a then x.count a else 0,fun a => if M.le g a then x.cost a else 0⟩

def strictPart (x : State α) : State α :=
  ⟨fun b => tally M.keys (fun a => M.ways a b*x.count a),
   fun b => M.price b*x.count b + tally M.keys (fun a =>
     M.ways a b*x.cost a+M.pay a b*x.count a)⟩

def diff (g : α) (x : State α) := M.strictPart (M.keep g x)
def step (g : α) (x : State α) := join (M.keep g x) (M.diff g x)

def read : List α → State α → Int
  | [], x => x.cost M.last
  | g::gs,x => read gs (M.step g x)

def chain : α → List α → Prop
  | _,[] => True
  | a,b::gs => M.le a b ∧ chain b gs

theorem restrict_twice {g h : α} (s : M.le g h) (x : State α) :
    M.keep h (M.keep g x) = M.keep h x := by
  apply ext <;> intro a <;> by_cases q : M.le h a
  · simp only [keep,if_pos q,if_pos (M.trans s q)]
  · simp only [keep,if_neg q]
  · simp only [keep,if_pos q,if_pos (M.trans s q)]
  · simp only [keep,if_neg q]

theorem advance {g h : α} (s : M.le g h) (x : State α) :
    M.step h (M.keep g x) = M.step h x := by
  simp only [step,diff,M.restrict_twice s]

theorem keep_join (g : α) (x y : State α) :
    M.keep g (join x y) = join (M.keep g x) (M.keep g y) := by
  apply ext <;> intro a <;> by_cases q : M.le g a <;> simp [keep,join,q]

theorem strict_join (x y : State α) :
    M.strictPart (join x y) = join (M.strictPart x) (M.strictPart y) := by
  apply ext <;> intro b
  · simp only [strictPart,join,Int.mul_add,plus]
  · simp only [strictPart,join,Int.mul_add,plus]
    omega

theorem step_join (g : α) (x y : State α) :
    M.step g (join x y) = join (M.step g x) (M.step g y) := by
  simp only [step,diff,keep_join,strict_join]
  apply ext <;> intro a <;> simp only [join] <;> omega

theorem linear (gs : List α) (x y : State α) :
    M.read gs (join x y) = M.read gs x + M.read gs y := by
  induction gs generalizing x y with
  | nil => rfl
  | cons g gs ih => rw [read,step_join,ih,read,read]

theorem erase {g : α} {gs : List α} (h : M.chain g gs) (x : State α) :
    M.read gs (M.keep g x) = M.read gs x := by
  cases gs with
  | nil => simp only [read,keep,if_pos (M.final _)]
  | cons a gs =>
    rw [chain] at h
    rw [read,advance _ h.1,read]

theorem split {g : α} {gs : List α} (h : M.chain g gs) (x : State α) :
    M.read (g::gs) x = M.read gs x + M.read gs (M.diff g x) := by
  rw [read,step,linear,erase _ h]

theorem weaken {a b : α} {gs : List α} (e : M.le a b) (p : M.chain b gs) :
    M.chain a gs := by
  cases gs with
  | nil => trivial
  | cons g gs =>
    rw [chain] at p ⊢
    exact ⟨M.trans e p.1,p.2⟩

#print axioms Insertion.Transfer.Net.split
end Net
end
end Insertion.Transfer
