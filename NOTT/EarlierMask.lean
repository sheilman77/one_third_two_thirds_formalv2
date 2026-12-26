import NOTT.Earlier
import NOTT.LeafRule
set_option backward.isDefEq.respectTransparency false

/- The bit test used in the two earlier-label rows counts exactly the
   qualifying predecessors. Indices in a word start at zero. -/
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

open Trace (Feature)
open Certificate

def containsAll (d : List Nat) (i j : Nat) :=
  (d.getD i 0) &&& (d.getD j 0)=d.getD j 0

def qualifying (d : List Nat) (i j : Nat) :=
  ((digits d.length (d.getD i 0)).filter
    (fun z => (d.getD z 0) &&& (d.getD j 0)==(d.getD j 0)))

def howMany (d : List Nat) (i j : Nat) := (qualifying d i j).length

variable (p : Profile R K L g) (b : n≤K)
include p b

theorem contains_iff (li : i<n) (lj : j<n) :
    containsAll (word (digit R g) n) i j ↔ Ideals.Sub (preds R (g j)) (preds R (g i)) := by
  rw [containsAll,word_get _ li,word_get _ lj,contained]
  constructor
  · intro q x v
    obtain ⟨t,u,rfl⟩ := p.cover x
    exact (pred_actual p u).mp (q t ((pred_actual p u).mpr v))
  intro e t s
  have l := (digit_bit.mp s).1
  exact (pred_actual p (by omega)).mpr (e _ (digit_bit.mp s).2)

theorem m_exact (w : Roster A) (li : i<n) (lj : j<n) :
    howMany (word (digit R g) n) i j = card A (Cuts.eligible R (g i) (g j)) := by
  let d := word (digit R g) n
  let ix := qualifying d i j
  have test : ∀ t, t ∈ ix ↔ t<n ∧ R (g t) (g i) ∧
      Ideals.Sub (preds R (g j)) (preds R (g t)) := by
    intro t
    have a : d.length=n := word_length _ _
    simp only [ix,qualifying,List.mem_filter,in_digits,beq_iff_eq,a]
    change ((t<n ∧ (d.getD i 0).testBit t=true) ∧ containsAll d t j) ↔ _
    by_cases h : t<n
    · rw [contains_iff p b h lj,show d.getD i 0=digit R g i from word_get _ li,
        pred_actual p (by omega)]
      simp [h]
    simp [h]
  have e : Cuts.eligible R (g i) (g j)=(fun a => a ∈ ix.map g) := by
    funext a;apply propext
    constructor
    · intro t
      obtain ⟨r,u,rfl⟩ := p.cover a
      exact List.mem_map.mpr ⟨r,(test r).mpr ⟨Nat.lt_trans (increasing p u t.1) li,t⟩,rfl⟩
    intro v
    obtain ⟨r,u,rfl⟩ := List.mem_map.mp v
    exact ((test r).mp u).2
  have dist : ix.Nodup := List.Pairwise.filter _ (List.Pairwise.filter _ List.nodup_range)
  have r : (ix.map g).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ dist
    intro a c v u de eq
    exact de (inject p (Nat.lt_of_lt_of_le ((test _).mp v).1 b)
      (Nat.lt_of_lt_of_le ((test _).mp u).1 b) eq)
  rw [e,Trace.count_mem w r,List.length_map]
  rfl

open Rank.One (W)
theorem earlier_masks (w : World R A K L) (ij : i<j) (lj : j<n)
    (c : containsAll (word (digit R g) n) i j) :
    let d := mean L (g j)-mean L (g i)
    let X := mean L (g i)-mean L (g j)+W R L (g j)
    let m := (↑(howMany (word (digit R g) n) i j):Int)
    33315*↑L.length+24855*X+20830*(m*↑L.length)≤100000*d ∧
    66465*↑L.length+49835*(m*↑L.length)≤100000*d := by
  rw [m_exact p b w.roster (i:=i) (by omega) lj]
  exact Cuts.earlier p w ij (by omega) ((contains_iff p b (by omega) lj).mp c)

#print axioms Insertion.Tree.m_exact
#print axioms Insertion.Tree.earlier_masks
end
end Insertion.Tree
