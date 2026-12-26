import NOTT.LabelWord
import NOTT.TraceFibers
set_option backward.isDefEq.respectTransparency false

/- The real ideals of a named prefix are in order-preserving bijection with
   the integer masks in the finite table. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

open Trace (Key)
abbrev Quota (R : α → α → Prop) (g : Nat → α) (n : Nat) :=
  Key R (named g n)
def code (x : Quota R g n) := mask (fun i => x.has (g i)) n

variable {u v : Quota R g n}
theorem membership (x : Quota R g n) :
    (code x).testBit i=true ↔ i<n ∧ x.has (g i) := bit _ _ _

theorem exact_order :
    Trace.le u v ↔ code v &&& code u = code u := by
  rw [code,code,mask_subset]
  refine ⟨fun h i _ t => h (g i) t,?_⟩
  intro h x t
  obtain ⟨i,l,rfl⟩ := u.named x t
  exact h i l t

theorem exact_code : code u=code v ↔ u=v := by
  refine ⟨?_,fun e => congrArg code e⟩
  intro h
  have a : Trace.le u v := exact_order.mpr (by rw [h,Nat.and_self])
  have b : Trace.le v u := exact_order.mpr (by rw [h,Nat.and_self])
  exact Trace.same (fun i => ⟨a i,b i⟩)

theorem word_small (R : α → α → Prop) (g : Nat → α) : Small (digit R g) :=
  fun _ => mask_lt _ _

theorem represented (x : Quota R g n) :
    code x ∈ ideals (word (digit R g) n) := by
  apply (ideals_exact (word_small R g)).mpr
  refine ⟨mask_lt _ _,?_⟩
  intro j l t i a
  exact (membership x).mpr ⟨Nat.lt_trans (digit_bit.mp a).1 l,
    x.ideal _ _ ((membership x).mp t).2 (digit_bit.mp a).2⟩

theorem terminal_code (d : Below R (named g n)) :
    code (Trace.full d : Quota R g n)=2^n-1 := by
  apply ext
  intro i
  rw [membership,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
  exact ⟨And.left,fun q => ⟨q,i,q,rfl⟩⟩

theorem empty_code (R : α → α → Prop) (g : Nat → α) (n : Nat) :
    code (Trace.empty R (named g n) : Quota R g n)=0 :=
  zero_code.mpr (fun _ _ v => v)

variable (p : Profile R K L g) (b : n≤K)
include p b

theorem all_codes {z : Nat} (m : z ∈ ideals (word (digit R g) n)) :
    ∃ x : Quota R g n, code x=z := by
  have t := (ideals_exact (word_small R g)).mp m
  let U := fun x => ∃ i, i<n ∧ z.testBit i=true ∧ g i=x
  have d : Below R U := by
    rintro a _ ⟨i,v,h,rfl⟩ r
    obtain ⟨j,l,rfl⟩ := p.cover a
    have q := increasing p l r
    exact ⟨j,Nat.lt_trans q v,t.2 i v h j (digit_bit.mpr ⟨q,r⟩),rfl⟩
  have e : Ideals.Sub U (named g n) := by rintro _ ⟨i,l,_,rfl⟩;exact ⟨i,l,rfl⟩
  refine ⟨⟨U,d,e⟩,?_⟩
  apply ext
  intro i
  rw [membership]
  constructor
  · rintro ⟨q,j,v,h,w⟩
    have r := inject p (Nat.lt_of_lt_of_le v b) (Nat.lt_of_lt_of_le q b) w
    rwa [←r]
  intro h
  have u : i<n := by
    have l := Nat.ge_two_pow_of_testBit h
    have r := t.1
    by_cases f : n≤i
    · have := Nat.pow_le_pow_right (by decide : 0<2) f;omega
    omega
  exact ⟨u,i,u,h,rfl⟩

theorem permit (m : Trace.Model R A (named g n)) (v : Valid (digit R g) K n r) :
    m.Permits (fun x => allowed r (code x) = true) := by
  intro x hx need
  obtain ⟨i,l,rfl⟩ := p.cover x
  have j : n≤i := Nat.le_of_not_lt (fun h => hx ⟨i,h,rfl⟩)
  have id : code (m.need [g i])=digit R g i := by
    apply ext
    intro t
    rw [membership,digit_bit]
    constructor
    · rintro ⟨a,_,y,mem,d⟩
      rw [List.mem_singleton.mp mem] at d
      exact ⟨by omega,d⟩
    rintro ⟨a,d⟩
    exact ⟨(named_iff p b (Nat.lt_trans a l)).mp (need _ d),need _ d,
      g i,List.mem_singleton.mpr rfl,d⟩
  rw [id]
  exact v.allow j l

#print axioms Insertion.Tree.all_codes
#print axioms Insertion.Tree.permit
end
end Insertion.Tree
