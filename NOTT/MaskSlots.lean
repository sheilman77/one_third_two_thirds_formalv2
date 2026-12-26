import NOTT.MaskIndex
set_option backward.isDefEq.respectTransparency false
/- Local integer tables suffice to reconstruct every entry of the transfer
   for an arbitrary exterior. No lists of permutations occur in the input. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

open Trace (Key Model Rate)
open Finite
variable {u v : Quota R g n} {z : Nat}


/-- Delete a maximal bit of y outside x. -/
def free (d : List Nat) (x y i : Nat) : Prop :=
  ¬ x.testBit i = true ∧ ∀ j ∈ digits d.length y, ¬ (d.getD j 0).testBit i = true

def backSum (d : List Nat) (x y : Nat) (f : Nat → Nat → Int) :=
  tally (digits d.length y) (fun i => if free d x y i then f (y ^^^ 2^i) i else 0)

structure Charges where
  root : Int
  step : Nat → Nat → Int
  price : Nat → Int
  bonus : Nat → Int

structure Agrees (h : Charges) (rate : Rate α) (R : α → α → Prop)
    (g : Nat → α) (n : Nat) : Prop where
  root : rate.root=h.root
  price : ∀ x : Quota R g n, rate.price x.has=h.price (code x)
  bonus : ∀ x : Quota R g n, rate.first x.has=h.bonus (code x)
  edge : ∀ (x : Quota R g n) i, i<n → ¬x.has (g i) →
    rate.edge x.has (g i)=h.step (code x) i

structure SlotTable (d : List Nat) (h : Charges) (w t : Nat → Nat → Int) : Prop where
  diag : ∀ x ∈ ideals d, w x x=1 ∧ t x x=0
  off : ∀ x ∈ ideals d, ∀ y ∈ ideals d, x≠y →
    w x y = backSum d x y (fun z _ => w x z) ∧
    t x y = backSum d x y (fun z i => t x z + w x z * h.step z i)

variable (p : Profile R K L g) (b : n≤K)
include p b

theorem can_pop (u v : Quota R g n) (l : i<n) (t : v.has (g i)) :
    Model.optionAt u v (g i) ↔ free (word (digit R g) n) (code u) (code v) i := by
  unfold free
  rw [word_length,inside_code l]
  constructor
  · rintro ⟨⟨_,q⟩,f⟩
    refine ⟨f,?_⟩
    intro j a
    have r := in_digits.mp a
    rw [word_get _ r.1,pred_actual p (Nat.lt_of_lt_of_le l b)]
    exact q _ ((membership v).mp r.2).2
  rintro ⟨e,f⟩
  refine ⟨⟨t,?_⟩,e⟩
  intro a c r
  obtain ⟨j,vj,rfl⟩ := v.named a c
  apply f j (in_digits.mpr ⟨vj,(membership v).mpr ⟨vj,c⟩⟩)
  rw [word_get _ vj]
  exact (pred_actual p (Nat.lt_of_lt_of_le l b)).mpr r

theorem transfer_sum (s : Roster A) (u v : Quota R g n)
    (F : Quota R g n → α → Int) (f : Nat → Nat → Int)
    (e : ∀ (x : Quota R g n) i, i<n → ¬x.has (g i) → F x (g i) = f (code x) i) :
    Model.liftLast A u v F = backSum (word (digit R g) n) (code u) (code v) f := by
  unfold Model.liftLast backSum
  rw [sum_digits p b s v,word_length]
  · apply equal
    intro i a
    obtain ⟨l,t⟩ := in_digits.mp a
    by_cases q : Model.optionAt u v (g i)
    · rw [dif_pos q,if_pos ((can_pop p b u v l ((membership v).mp t).2).mp q)]
      rw [e (Model.pop v (g i) q.1) i l (fun r => r.2 rfl),flip p b v q.1 l]
    rw [dif_neg q,if_neg (fun z => q ((can_pop p b u v l ((membership v).mp t).2).mpr z))]
  intro a c
  exact dif_neg (fun d => c d.1.1)

theorem tables (m : Model R A (named g n)) {rate : Rate α}
    {h : Charges} {w t : Nat → Nat → Int}
    (v : Agrees h rate R g n) (s : SlotTable (word (digit R g) n) h w t) :
    ∀ x y : Quota R g n, m.ways x y=w (code x) (code y) ∧
      m.total rate x y=t (code x) (code y) := by
  apply m.slot_dp rate (fun x y => w (code x) (code y)) (fun x y => t (code x) (code y))
  · exact fun x => s.diag _ (represented x)
  intro x y z
  obtain ⟨a,q⟩ := s.off _ (represented x) _ (represented y) (fun u => z (exact_code.mp u))
  constructor
  · exact a.trans (transfer_sum p b m.roster x y _ _ (fun _ _ _ _ => rfl)).symm
  refine q.trans (transfer_sum p b m.roster x y _ _ ?_).symm
  intro j i l u
  rw [v.edge j i l u]

#print axioms Insertion.Tree.tables
end
end Insertion.Tree
