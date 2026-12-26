import NOTT.Incident
import NOTT.ToLedger
import NOTT.Overlap

/- Indices 0,...,K-1 are in increasing mean order. The ideal ends
   at a.last. Its ledger entries go backwards from there. The extra
   entry after 0 is an artificial floor, with rank -1 and wait 1. -/
namespace Insertion.ToLedger
open Rank Rank.One Ledger.Geometry Ledger.Overlap
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 28000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {p : Int} {a : Ledger.Data} {g : Nat → α}

def back (a : Ledger.Data) (g : Nat → α) (j : Nat) := g (a.last-j)

def dev (L : List (α → Int)) (g : Nat → α) (p : Int) (i : Nat) :=
    unit p*(mean L (g i)-↑i*↑L.length)

structure Layout (R : α → α → Prop) (K : Nat) (L : List (α → Int))
    (g : Nat → α) (p : Int) (a : Ledger.Data) : Prop where
  hyp : Hyp R (↑K) L
  many : 2 ≤ K
  top : a.last < K
  pos : 0 < p
  common : a.N = p*↑L.length
  sorted : ∀ i j, i < j → j < K → mean L (g i) < mean L (g j)
  bounded : ∀ i, i < K → -10*a.D ≤ dev L g p i ∧ dev L g p i ≤ 10*a.D
  attained : dev L g p a.last = -10*a.D
  maximal : ∀ i, i < K → unit p*W R L (g i) ≤ a.W
  maximum : ∃ i, i < K ∧ a.W=unit p*W R L (g i)
  time : ∀ j, j ≤ a.last → a.T j=unit p*(mean L (g a.last)-mean L (back a g j))
  wait : ∀ j, j ≤ a.last → a.U j=unit p*W R L (back a g j)
  sentinel : a.T (a.last+1)=unit p*(mean L (g a.last)+↑L.length)
  bottom : a.U (a.last+1)=1000000*a.N

namespace Layout
variable (c : Layout R K L g p a)
include c

theorem size : 0 < a.N := by rw [c.common];exact Int.mul_pos c.pos c.hyp.size
theorem scale_pos : 0 < unit p := by have := c.pos;unfold unit;omega

theorem nonneg : 0 ≤ a.D := by have := c.bounded _ c.top;omega

theorem ordered {i j : Nat} (v : i < j) (w : j ≤ a.last) :
    mean L (back a g j) < mean L (back a g i) := by
  have := c.top
  exact c.sorted _ _ (by omega) (by omega)

theorem diff {i j : Nat} (v : i ≤ a.last) (w : j ≤ a.last) :
    a.T j-a.T i=unit p*(mean L (back a g i)-mean L (back a g j)) := by
  rw [c.time j w,c.time i v];ipoly

theorem track : Tree.Tracks L (back a g) a.T p 0 a.last := by
  intro i j v w
  rw [Nat.zero_add,Nat.zero_add,c.diff (by omega) w];rfl

theorem zero : a.T 0 = 0 := by rw [c.time 0 (by omega)];simp [back]

theorem low (j : Nat) (w : j ≤ a.last+1) : 1000000*a.N ≤ a.U j := by
  by_cases b : j=a.last+1
  · rw [b,c.bottom];omega
  rw [c.common,c.wait j (by omega),←Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_left (c.hyp.waits _).1 (Int.le_of_lt c.scale_pos)

theorem high (j : Nat) (w : j ≤ a.last) : a.U j ≤ a.W := by
  rw [c.wait j w,back]
  exact c.maximal _ (by have := c.top;omega)

theorem ticks (j : Nat) (w : j ≤ a.last) :
    a.T j = SpanStep.mul (j*1000000) a.N - 10*a.D - dev L g p (a.last-j) := by
  have z := c.attained
  rw [c.time _ w,c.common,SpanStep.mul,Int.natCast_mul,show ∀ x : Int, x-10*a.D=x+dev L g p a.last by intro x;omega,dev,dev,
    Int.ofNat_sub w,back,unit]
  change 1000000*p*_ = ↑j*1000000*(p*↑L.length)+_ - _
  ipoly

theorem sandwich (j : Nat) (v : j ≤ a.last) :
    SpanStep.mul (j*1000000) a.N-20*a.D ≤ a.T j ∧
      a.T j ≤ SpanStep.mul (j*1000000) a.N := by
  rw [c.ticks j v]
  have := c.bounded (a.last-j) (by have := c.top;omega)
  omega

theorem ceiling (j : Nat) (v : j ≤ a.last+1) : a.T j ≤ SpanStep.mul (j*1000000) a.N := by
  by_cases b : j ≤ a.last
  · exact (c.sandwich j b).2
  have t := c.attained
  have e := c.nonneg
  rw [show j=a.last+1 by omega,c.sentinel,c.common,SpanStep.mul,Int.natCast_mul,Int.natCast_succ]
  change _ ≤ (↑a.last+1)*1000000*(p*↑L.length)
  rw [show (↑a.last+1)*1000000*(p*↑L.length) =
      unit p*(mean L (g a.last)+↑L.length)-dev L g p a.last by unfold dev unit;ipoly]
  omega

theorem step (i : Nat) :
    unit p*(mean L (g (i+1))-mean L (g i)) =
      1000000*a.N + dev L g p (i+1)-dev L g p i := by
  rw [c.common,dev,dev,Int.natCast_succ,unit];ipoly

theorem next (i : Nat) (v : i < K) :
    ∃ r, r+1 < K ∧ (r=i ∨ r+1=i) ∧
    unit p*(mean L (g (r+1))-mean L (g r)) ≤ 1000000*a.N+10*a.D := by
  have t := c.many
  by_cases s : 0 ≤ dev L g p i ∧ i+1 < K
  · refine ⟨i,s.2,Or.inl rfl,?_⟩
    rw [c.step]
    have := c.bounded _ s.2
    omega
  have ip : 0 < i := by
    by_cases z : i=0
    · subst i
      have b : 0 ≤ mean L (g 0) :=
        Finite.positive (fun f q => (((c.hyp.lists.exactList _).mp q).bound _).1)
      have e : 0 ≤ dev L g p 0 := by
        rw [dev];exact Int.mul_nonneg (Int.le_of_lt c.scale_pos) (by simp [b])
      omega
    omega
  have m : dev L g p i ≤ 0 := by
    by_cases q : i+1<K
    · omega
    have k : K=i+1 := by omega
    have h : mean L (g i) ≤ ↑L.length*↑i := by
      rw [←Finite.const];apply Finite.mono
      intro f d
      have l := (((c.hyp.lists.exactList _).mp d).bound (g i)).2
      omega
    rw [dev,Int.mul_comm (↑i)]
    have u := Int.mul_le_mul_of_nonneg_left (show mean L (g i)-↑L.length*↑i ≤ 0 by omega)
      (Int.le_of_lt c.scale_pos)
    rwa [Int.mul_zero] at u
  refine ⟨i-1,by omega,Or.inr (by omega),?_⟩
  rw [c.step,show i-1+1=i by omega]
  have := c.bounded (i-1) (by omega)
  omega

#print axioms Insertion.ToLedger.Layout.next
end Layout
end Insertion.ToLedger
