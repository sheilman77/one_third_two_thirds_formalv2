import NOTT.CodeKeys
import NOTT.SlotDP
set_option backward.isDefEq.respectTransparency false
/- Evaluate cardinalities and sums directly on zero-based bit indices. -/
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


def digits (n z : Nat) := (List.range n).filter z.testBit
theorem in_digits : i ∈ digits n z ↔ i<n ∧ z.testBit i=true := by simp [digits]

theorem word_get (c : Nat → Nat) (h : i<n) : (word c n).getD i 0=c i := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [word,List.getD_eq_getElem?_getD]
    by_cases e : i<n
    · rw [List.getElem?_append_left (by simpa using e)]
      simpa [List.getD_eq_getElem?_getD] using ih e
    rw [List.getElem?_append_right (by simp;omega),word_length,show i=n by omega,Nat.sub_self]
    rfl

theorem inside_code (t : i<n) : (code u).testBit i=true ↔ u.has (g i) := by
  rw [membership,and_iff_right t]

theorem pred_actual (p : Profile R K L g) (t : i<K) :
    (digit R g j).testBit i=true ↔ R (g i) (g j) :=
  ⟨fun a => (digit_bit.mp a).2,fun a => digit_bit.mpr ⟨increasing p t a,a⟩⟩

theorem namedList (x : Quota R g n) (i : α) :
    i ∈ (digits n (code x)).map g ↔ x.has i := by
  constructor
  · intro v
    obtain ⟨j,a,rfl⟩ := List.mem_map.mp v
    exact (membership x).mp (in_digits.mp a).2 |>.2
  intro h
  obtain ⟨j,l,rfl⟩ := x.named _ h
  exact List.mem_map.mpr ⟨j,in_digits.mpr ⟨l,(membership x).mpr ⟨l,h⟩⟩,rfl⟩

theorem restricted_sum (w : Roster A) {H : α → Prop} {B : List α} (d : B.Nodup)
    (e : ∀ i, i ∈ B ↔ H i) (f : α → Int) (off : ∀ i, ¬ H i → f i=0) :
    tally A f=tally B f := by
  have h : tally A f = tally A (fun i => if i ∈ B then f i else 0) := by
    apply equal
    intro i _
    split
    · rfl
    exact off i (fun z => (by assumption : i ∉ B) ((e i).mpr z))
  rw [h]
  have t := Finite.slice (fun i => i ∈ B) True f w.unique d (by
    intro i; simp [w.covers i])
  simpa using t

variable (p : Profile R K L g) (b : n≤K)
include p b

theorem no_rep (z : Nat) : ((digits n z).map g).Nodup := by
  apply List.pairwise_map.mpr
  have d : (digits n z).Nodup := List.Pairwise.filter _ List.nodup_range
  apply List.Pairwise.imp_of_mem _ d
  intro i j a t r h
  exact r (inject p (Nat.lt_of_lt_of_le (in_digits.mp a).1 b)
    (Nat.lt_of_lt_of_le (in_digits.mp t).1 b) h)

theorem card_mask (w : Roster A) (x : Quota R g n) :
    card A x.has=(digits n (code x)).length := by
  have e : x.has=(fun i => i ∈ (digits n (code x)).map g) :=
    funext (fun i => propext (namedList x i).symm)
  rw [e,Trace.count_mem w (no_rep p b _), List.length_map]

theorem sum_digits (w : Roster A) (x : Quota R g n) (f : α → Int)
    (off : ∀ i, ¬x.has i → f i=0) :
    tally A f=tally (digits n (code x)) (fun i => f (g i)) := by
  rw [restricted_sum w (no_rep p b _) (namedList x) f off,mapped]

theorem flip (v : Quota R g n) (h : Peak R v.has (g i)) (t : i<n) :
    code (Model.pop v (g i) h) = (code v ^^^ 2^i) := by
  apply ext
  intro j
  rw [membership,Nat.testBit_xor,Nat.testBit_two_pow]
  change (j<n ∧ v.has (g j) ∧ g j ≠ g i) ↔ _
  by_cases e : i=j
  · subst j
    simp [t,(membership v).mpr ⟨t,h.1⟩]
  simp only [e,decide_false,Bool.xor_false,membership]
  exact ⟨fun m => ⟨m.1,m.2.1⟩,fun m => ⟨m.1,m.2,fun u => e
    (inject p (Nat.lt_of_lt_of_le t b) (Nat.lt_of_lt_of_le m.1 b) u.symm)⟩⟩

#print axioms Insertion.Tree.flip
#print axioms Insertion.Tree.card_mask
end
end Insertion.Tree
