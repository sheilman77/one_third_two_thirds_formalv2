import NOTT.DistanceTwo
import NOTT.Curve

/- The correction in up compensates exactly for any slack in the
   negative moment estimate. It lets the positive geometric bound
   propagate by the same one-step calculation as the atoms. -/
namespace Insertion.Law
open Finite Rank.One
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 18000

def cdf (a : Law) (j : Int) := tally a.vals (fun v => if v ≤ j then 1 else 0)
def short (a : Law) (j : Int) := tally a.vals (fun v => pos (j-v))
def up (a : Law) (j : Int) := a.b*a.short j + a.P*a.P - a.b*a.neg 0
def Local (a : Law) := a.freq 2 ≤ a.b+a.freq 3

variable {a : Law} {j : Int}

theorem cdf_zero (t : a.Setup) : a.cdf 0 = a.P := by
  apply equal
  intro v h
  have := t.nz v h
  split <;> split <;> omega

theorem cdf_step (a : Law) (j : Int) : a.cdf (j+1) = a.cdf j+a.freq (j+1) := by
  unfold cdf freq
  rw [←plus]
  apply equal
  intro v _
  unfold atom
  split <;> split <;> split <;> omega

theorem cdf_max (a : Law) (j : Int) : a.cdf j ≤ a.S := by
  have g : a.S = tally a.vals (fun _ => 1) := by rw [const,Int.mul_one];rfl
  rw [g]
  apply mono
  intro v _
  split <;> omega

theorem short_zero (a : Law) : a.short 0 = a.neg 0 := by
  simp only [short,neg,Int.zero_sub,Int.sub_zero]

theorem short_step (a : Law) (j : Int) : a.short (j+1) = a.short j+a.cdf j := by
  unfold short cdf
  rw [←plus]
  apply equal
  intro v _
  unfold pos
  split <;> omega

theorem price_lower (a : Law) (j : Int) : j*a.S ≤ a.D+a.short j := by
  have u : tally a.vals (fun _ => j) ≤ tally a.vals (fun v => v+pos (j-v)) := by
    apply mono
    intro v _
    unfold pos;omega
  rw [const,plus _ (fun v => v) (fun v => pos (j-v)),Int.mul_comm] at u
  exact u

theorem up_zero (a : Law) : a.up 0 = a.P*a.P := by
  rw [up,short_zero];omega

theorem up_step (a : Law) (j : Int) : a.up (j+1) = a.up j+a.b*a.cdf j := by
  unfold up
  rw [short_step,Int.mul_add];omega

theorem up_big (t : a.Setup) (j : Int) : a.b*a.short j ≤ a.up j := by
  have := initial t
  unfold up;omega

theorem frequency_step (t : a.Setup) (n : Nat) :
    a.P*a.freq (↑n+1) ≤ a.b*a.cdf ↑n := by
  induction n with
  | zero =>
    rw [show (↑(0:Nat):Int)=0 by rfl,cdf_zero t,Int.mul_comm]
    exact Int.le_refl _
  | succ n ih =>
    rw [Int.natCast_succ]
    have q := increase (j:=↑n+1) t (by omega)
    rw [Int.add_mul] at q
    rw [cdf_step,Int.mul_add]
    omega

theorem cdf_growth (t : a.Setup) (n : Nat) :
    a.P*a.cdf (↑n+1) ≤ (a.P+a.b)*a.cdf ↑n := by
  have h := frequency_step t n
  rw [cdf_step,Int.mul_add,Int.add_mul]
  omega

theorem up_cdf (t : a.Setup) (n : Nat) : a.P*a.cdf ↑n ≤ a.up ↑n := by
  induction n with
  | zero =>
    rw [show (↑(0:Nat):Int)=0 by rfl,up_zero,cdf_zero t]
    exact Int.le_refl _
  | succ n ih =>
    have u := cdf_growth t n
    rw [Int.add_mul] at u
    rw [Int.natCast_succ,up_step]
    omega

theorem up_growth (t : a.Setup) (n : Nat) :
    a.P*a.up (↑n+1) ≤ (a.P+a.b)*a.up ↑n := by
  rw [up_step,Int.mul_add,Int.mul_left_comm a.P a.b,Int.add_mul]
  have h := Int.mul_le_mul_of_nonneg_left (up_cdf t n) (Int.le_of_lt t.pos)
  omega

theorem second_limit (s : a.Setup) (l : a.Local) : 2*a.freq 2 ≤ a.S-a.P := by
  have q := a.cdf_max (2+1)
  rw [cdf_step] at q
  have t := a.cdf_step 1
  have u := a.cdf_step 0
  rw [cdf_zero s] at u
  change a.cdf 2=a.cdf 1+a.freq 2 at t
  change a.cdf 1=a.P+a.freq 1 at u
  change a.cdf 2+a.freq 3 ≤ a.S at q
  unfold Local b at l
  omega

theorem two_lower (s : a.Setup) (l : a.Local) :
    5*a.S ≤ 2*a.D+(2*a.neg 0+5*a.P+4*a.b) := by
  have h := a.price_lower 3
  have u : a.short 3 = a.short 2+a.cdf 2 := a.short_step 2
  have v : a.short 2 = a.short 1+a.cdf 1 := a.short_step 1
  have w : a.short 1 = a.neg 0+a.P := by
    simpa only [Int.zero_add,short_zero,cdf_zero s] using a.short_step 0
  have i : a.cdf 2=a.cdf 1+a.freq 2 := a.cdf_step 1
  have k : a.cdf 1=a.P+a.b := by rw [←cdf_zero s]; exact a.cdf_step 0
  have m := second_limit s l
  omega

#print axioms Insertion.Law.up_growth
#print axioms Insertion.Law.two_lower
end Insertion.Law
