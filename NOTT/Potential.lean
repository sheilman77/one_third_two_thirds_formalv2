import NOTT.Degree

/- The suffix-cost shortcut. A lower bound for each possible remaining
   named path is sufficient, even if some paths have negative cost. -/
namespace Insertion.Transfer
open Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 25000
variable {α : Type}

namespace Net
variable (M : Net α) {g h : α} {gs : List α} {x y : State α} {k : Nat}

def Good (C : α → Int) (g : α) (x : State α) :=
  ∀ a, M.le g a → 0 ≤ x.count a ∧ 0 ≤ x.cost a + C a*x.count a

structure Potential (C : α → Int) (g : α) : Prop where
  endCost : C M.last = 0
  price : ∀ a, M.le g a → 0 ≤ M.price a
  charge : ∀ a ∈ M.keys, M.le g a → ∀ b,
    M.ways a b*C a ≤ M.pay a b + C b*M.ways a b

def Safe (g : α) (x : State α) := ∀ gs, M.chain g gs → 0 ≤ M.read gs x

variable {C : α → Int}

theorem keep_good (b : M.Good C g x) (e : M.le g h) (a : α) :
    0 ≤ (M.keep h x).count a ∧ 0 ≤ (M.keep h x).cost a + C a*(M.keep h x).count a := by
  by_cases v : M.le h a
  · simpa only [keep,if_pos v] using b a (M.trans e v)
  simp [keep,v]

theorem narrow (u : M.Potential C g) (e : M.le g h) : M.Potential C h :=
  ⟨u.endCost,fun a v => u.price a (M.trans e v),
    fun a ha v => u.charge a ha (M.trans e v)⟩

theorem safe_diff (u : M.Potential C g) (b : M.Good C g x) (e : M.le g h) :
    M.Good C h (M.diff h x) := by
  intro j hj
  let t := M.keep h x
  have q : ∀ a, 0 ≤ t.count a ∧ 0 ≤ t.cost a + C a*t.count a :=
    M.keep_good b e
  have c : 0 ≤ M.price j*t.count j := Int.mul_nonneg (u.price j (M.trans e hj)) (q j).1
  refine ⟨positive (fun i hi => Int.mul_nonneg (M.counts i hi j) (q i).1),?_⟩
  change 0 ≤ M.price j*t.count j +
    tally M.keys (fun i => M.ways i j*t.cost i+M.pay i j*t.count i) +
    C j*tally M.keys (fun i => M.ways i j*t.count i)
  rw [Int.add_assoc,←scale,←plus]
  apply Int.add_nonneg c
  apply positive
  intro i hi
  by_cases v : M.le h i
  · have a := Int.mul_nonneg (M.counts i hi j) (q i).2
    have f := Int.mul_le_mul_of_nonneg_right (u.charge i hi (M.trans e v) j) (q i).1
    rw [Int.mul_add,←Int.mul_assoc _ (C i)] at a
    rw [Int.add_mul,Int.mul_assoc (C j)] at f
    omega
  simp [t,keep,v]

theorem safe_step (u : M.Potential C g) (b : M.Good C g x) (e : M.le g h) :
    M.Good C h (M.step h x) := by
  intro j hj
  have a := M.safe_diff u b e j hj
  have t := M.keep_good b e j
  simp only [step,join,Int.mul_add]
  constructor <;> omega

theorem shortcut (u : M.Potential C g) (b : M.Good C g x) : M.Safe g x := by
  intro w h
  induction w generalizing x g with
  | nil =>
    have t := (b M.last (M.final _)).2
    simpa only [read,u.endCost,Int.zero_mul,Int.add_zero] using t
  | cons a w ih =>
    rw [chain] at h
    exact ih (M.narrow u h.1) (M.safe_step u b h.1) h.2

/-- Soundness of one recursive node. Children can mix both kinds of
    step and may stop at any independently established safe state. -/
theorem branch (top : 0 ≤ x.cost M.last)
    (children : ∀ a, M.le g a → M.Safe a (M.diff a x) ∨ M.Safe a (M.step a x)) :
    M.Safe g x := by
  intro w h
  induction w with
  | nil => exact top
  | cons a w ih =>
    rw [chain] at h
    rcases children a h.1 with y|y
    · rw [M.split h.2]
      exact Int.add_nonneg (ih (M.weaken h.1 h.2)) (y _ h.2)
    · exact y _ h.2

#print axioms Insertion.Transfer.Net.shortcut
#print axioms Insertion.Transfer.Net.branch
end Net
end
end Insertion.Transfer
