import NOTT.MaskTransfer
set_option backward.isDefEq.respectTransparency false
/- Numeric coordinate names used by the certificate. A bit set denotes
   precisely the indicated named points, with no unnamed members. -/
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

def members (g : Nat → α) (n z : Nat) (a : α) :=
  ∃ i, i<n ∧ z.testBit i=true ∧ g i=a

inductive Field
  | rank (i : Nat)
  | last (i : Nat)
  | inv (i j : Nat)
  | run (z : Nat)
  deriving DecidableEq

def Field.fits (d : List Nat) : Field → Prop
  | .rank i | .last i => i<d.length
  | .inv i j => i<j ∧ j<d.length
  | .run z => z ∈ ideals d

def Field.read (g : Nat → α) (n : Nat) : Field → Feature α
  | .rank i => .rank (g i)
  | .last i => .last (g i)
  | .inv i j => .earlier (g j) (g i)
  | .run z => .initial (members g n z)

def timeFee (n z : Nat) : Charges :=
  ⟨0, fun y i => if y &&& z ≠ z ∧ (y ||| 2^i) &&& z=z
        then ↑(digits n y).length+1 else 0,
    fun y => if y &&& z=z then 0 else 1, fun _ => 0⟩

def Field.fee (d : List Nat) : Field → Charges
  | .rank i => timeFee d.length (2^i)
  | .last i => timeFee d.length (d.getD i 0)
  | .inv i j => ⟨0,fun y k => if k=j ∧ y.testBit i≠true then 1 else 0,
      fun _ => 0, fun _ => 0⟩
  | .run z => ⟨0,fun _ _ => 0,fun _ => 0,fun y => if z=y then 1 else 0⟩

theorem members_code (x : Quota R g n) : members g n (code x)=x.has := by
  funext a
  apply propext
  rw [←namedList x a]
  simp only [members,List.mem_map,in_digits,and_assoc]

theorem singleton (l : i<n) : members g n (2^i) = (fun a => a=g i) := by
  funext a
  apply propext
  simp only [members,Nat.testBit_two_pow,decide_eq_true_eq]
  refine ⟨?_,fun e => ⟨i,l,rfl,e.symm⟩⟩
  rintro ⟨j,_,rfl,v⟩
  exact v.symm

theorem small_index (lt : z<2^n) (w : z.testBit i=true) : i<n := by
  by_cases h : n≤i
  · have := Nat.pow_le_pow_right (by decide : 0<2) h
    have := Nat.ge_two_pow_of_testBit w
    omega
  omega

variable (p : Profile R K L g) (b : n≤K)
include p b

theorem denote (t : i<n) : members g n z (g i) ↔ z.testBit i=true := by
  refine ⟨?_,fun e => ⟨i,t,e,rfl⟩⟩
  rintro ⟨j,l,a,q⟩
  rwa [←inject p (Nat.lt_of_lt_of_le l b) (Nat.lt_of_lt_of_le t b) q]

omit b in
theorem pred_set (l : i<n) :
    members g n (digit R g i)=(fun a => R a (g i)) := by
  funext a
  apply propext
  obtain ⟨j,u,rfl⟩ := p.cover a
  refine ⟨?_,fun e => ⟨j,Nat.lt_trans (increasing p u e) l,(pred_actual p u).mpr e,rfl⟩⟩
  rintro ⟨k,v,w,q⟩
  rw [←q]
  exact (digit_bit.mp w).2

theorem fits_legal {f : Field} (e : f.fits (word (digit R g) n)) :
    Feature.legal (named g n) (f.read g n) := by
  cases f with
  | rank i | last i =>
    simp only [Field.fits,word_length] at e
    exact ⟨i,e,rfl⟩
  | inv i j =>
    simp only [Field.fits,word_length] at e
    exact ⟨⟨j,e.2,rfl⟩,⟨i,Nat.lt_trans e.1 e.2,rfl⟩,
      Ne.symm (p.hyp.orientation (p.sorted _ _ e.1 (Nat.lt_of_lt_of_le e.2 b))).1⟩
  | run => trivial

theorem members_equal (lt : z<2^n) (x : Quota R g n) :
    members g n z=x.has ↔ z=code x := by
  constructor
  · intro h
    apply ext
    intro i
    by_cases l : i<n
    · rw [inside_code l,←h,denote p b l]
    exact ⟨fun u => False.elim (l (small_index lt u)),fun t => False.elim (l ((membership x).mp t).1)⟩
  intro h
  rw [h,members_code]

omit p b in
theorem members_sub (lt : z<2^n) (x : Quota R g n) :
    Ideals.Sub (members g n z) x.has ↔ code x &&& z=z := by
  rw [contained]
  refine ⟨fun e i t => (membership x).mpr ⟨small_index lt t,e _ ⟨i,small_index lt t,t,rfl⟩⟩,?_⟩
  rintro e _ ⟨i,_,h,rfl⟩
  exact ((membership x).mp (e _ h)).2

theorem plus_sub (lt : z<2^n) (x : Quota R g n) (l : i<n) :
    Ideals.Sub (members g n z) (fun a => x.has a ∨ a=g i) ↔
      (code x ||| 2^i) &&& z=z := by
  rw [contained]
  simp only [Nat.testBit_or,Bool.or_eq_true,Nat.testBit_two_pow,decide_eq_true_eq]
  constructor
  · intro e j v
    have u := small_index lt v
    rcases e (g j) ⟨j,u,v,rfl⟩ with h|h
    · exact Or.inl ((membership x).mpr ⟨u,h⟩)
    exact Or.inr (inject p (Nat.lt_of_lt_of_le l b) (Nat.lt_of_lt_of_le u b) h.symm)
  rintro e _ ⟨j,_,t,rfl⟩
  exact (e j t).imp (fun q => ((membership x).mp q).2) (fun q => congrArg g q.symm)

#print axioms Insertion.Tree.plus_sub
end
end Insertion.Tree
