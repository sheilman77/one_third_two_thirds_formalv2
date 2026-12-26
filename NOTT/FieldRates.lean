import NOTT.MaskFields
set_option backward.isDefEq.respectTransparency false

/- Each numeric column has the same meaning in the mask transfer and
   in the sum over genuine extensions. This survives arbitrary signed
   integer combinations, including the rounded certificate score. -/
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


def Charges.add (w : Int) (a b : Charges) : Charges :=
  ⟨w*a.root + b.root,fun z i => w*a.step z i+b.step z i,
    fun z => w*a.price z+b.price z,fun z => w*a.bonus z+b.bonus z⟩

def Charges.fixed (a : Int) : Charges := ⟨a,fun _ _ => 0,fun _ => 0,fun _ => 0⟩

def fees (d : List Nat) (u : Row Field) : List Field → Charges
  | [] => Charges.fixed u.term
  | f::t => Charges.add (u.coeff f) (f.fee d) (fees d u t)

theorem add_agrees {a b : Charges} {c d : Rate α} (w : Int)
    (e : Agrees a c R g n) (t : Agrees b d R g n) :
    Agrees (Charges.add w a b) (Rate.axpy w c d) R g n := by
  constructor
  · simp only [Charges.add,Rate.axpy,e.root,t.root]
  · intro x
    simp only [Charges.add,Rate.axpy,e.price,t.price]
  · intro x
    simp only [Charges.add,Rate.axpy,e.bonus,t.bonus]
  intro x i l s
  simp only [Charges.add,Rate.axpy,e.edge x i l s,t.edge x i l s]

theorem pow_step (v : i<n) : 2^i < 2^n := by
  have b := Nat.pow_le_pow_right (by decide : 0<2) (show i+1≤n from v)
  rw [Nat.pow_succ] at b
  have h : 0 < 2^i := Nat.pow_pos (by decide)
  omega

variable (p : Profile R K L g) (b : n≤K) (w : Roster A)
include p b w

theorem timing (lt : z<2^n) :
    Agrees (timeFee n z) (Trace.time A (members g n z)) R g n := by
  constructor
  · rfl
  · intro x
    simp only [Trace.time,timeFee,members_sub lt]
  · intro; rfl
  intro x i l _
  simp only [Trace.time,timeFee,members_sub lt,plus_sub p b lt x l,card_mask p b w,ne_eq]

theorem charge_field {f : Field} (v : f.fits (word (digit R g) n)) :
    Agrees (f.fee (word (digit R g) n)) (Feature.cost R A (f.read g n)) R g n := by
  cases f with
  | rank i =>
    simp only [Field.fits,word_length] at v
    have h := timing p b w (pow_step v)
    rw [singleton v] at h
    simpa only [Field.fee,word_length,Field.read,Feature.cost] using h
  | last i =>
    simp only [Field.fits,word_length] at v
    have a := Nat.lt_trans (word_small R g i) (pow_step v)
    have h := timing p b w a
    rw [pred_set p v] at h
    simpa only [Field.fee,word_length,word_get _ v,Field.read,Feature.cost] using h
  | inv i j =>
    simp only [Field.fits,word_length] at v
    refine ⟨rfl,fun _ => rfl,fun _ => rfl,?_⟩
    intro x k l _
    have e : g k=g j ↔ k=j := ⟨inject p (by omega) (by omega),congrArg g⟩
    simp only [Field.fee,Field.read,Feature.cost,Trace.precedes,ne_eq,e,
      inside_code (Nat.lt_trans v.1 v.2)]
  | run z =>
    have a : z<2^n := ((ideals_exact (word_small R g)).mp v).1
    refine ⟨rfl,fun _ => rfl,?_,fun _ _ _ _ => rfl⟩
    intro x
    simp only [Field.fee,Field.read,Feature.cost,Trace.event,members_equal p b a]

def semantic (R : α → α → Prop) (A : List α) (g : Nat → α) (n : Nat)
    (u : Row Field) (I : List Field) :=
  Rate.rates (fun i : Field => Feature.cost R A (i.read g n)) u I

theorem all_fees (u : Row Field) (I : List Field)
    (h : ∀ f∈I, f.fits (word (digit R g) n)) :
    Agrees (fees (word (digit R g) n) u I) (semantic R A g n u I) R g n := by
  unfold semantic
  induction I with
  | nil => exact ⟨rfl,fun _ => rfl,fun _ => rfl,fun _ _ _ _ => rfl⟩
  | cons f t ih =>
    rw [fees,Rate.rates]
    exact add_agrees _ (charge_field p b w (h _ (by simp))) (ih (fun j v => h j (by simp [v])))

#print axioms Insertion.Tree.all_fees
end
end Insertion.Tree
