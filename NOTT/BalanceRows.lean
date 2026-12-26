import NOTT.RunMask
import NOTT.Persistence
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

def denom (d : List Nat) (i : Nat) : Int :=
  200*↑i+372-100*↑(digits d.length (d.getD i 0)).length

namespace Scene
variable (s : Scene d r)
theorem label_size (z : Nat) :
    card s.A (s.labels z)=(digits d.length z).length := by
  have t : s.labels z=(fun a => a ∈ (digits d.length z).map s.g) := by
    funext a;apply propext
    simp only [labels,members,List.mem_map,in_digits,and_assoc]
  rw [t,Trace.count_mem s.roster (no_rep s.prof s.room _),List.length_map]

theorem scale_eq (h : i<d.length) : denominator s.R s.A s.g i=denom d i := by
  unfold denominator denom
  rw [←s.before_eq h,s.label_size]

theorem exterior_row (h : i<d.length) (m : z ∈ ideals d) (b : ready d z i) :
    100*s.stop z≤denom d i*s.stop (z ||| 2^i) := by
  have q := s.world.exterior_step s.prof (s.valid h) (rest_below (s.ideal m))
    ((s.next h).mpr b) (show s.D (s.g i) from ⟨i,h,rfl⟩)
  rw [s.enlarge h,s.scale_eq h] at q
  exact q

theorem outside_min (h : r=0) : ∃ i, d.length≤i ∧ i<s.K ∧ ∀ a, ¬s.R a (s.g i) := by
  have v := s.mode
  subst r
  cases v with
  | zero req =>
    obtain ⟨i,l,p,q⟩ := req
    exact ⟨i,l,p,(minimal_iff s.prof).mp q⟩

theorem persist_zero (h : r=0) (m : z ∈ ideals d) : s.start z < 28*s.stop z := by
  obtain ⟨i,l,t,q⟩ := s.outside_min h
  let x : Quota s.R s.g d.length := ⟨s.labels z,s.ideal m,s.known z⟩
  exact Score.mode_zero s.world s.prof x (fun p => Nat.not_lt.mpr l
    ((named_iff s.prof s.room t).mp p)) q

end Scene

inductive BalanceRule (d : List Nat) (r : Nat) : Form → Prop
  | flow (z : Nat) (a : Int) : BalanceRule d r (times a (flowRow d z))
  | event {z : Nat} {e : Nat → Int} (q : Counts d e) (m : z ∈ ideals d) (a : Int) :
      BalanceRule d r (times a [(run z,1),(lam z,-e z)])
  | fkm {i z : Nat} (h : i<d.length) (m : z ∈ ideals d) (b : ready d z i) :
      BalanceRule d r [(lam z,100),(lam (z ||| 2^i),-denom d i)]
  | exterior {z : Nat} (h : r=0) (m : z ∈ ideals d) :
      BalanceRule d r [(startVar z,1),(lam z,-28)]

theorem balance_standard (d : List Nat) (r : Nat) : Standard (BalanceRule d r) d r := by
  intro s _ p
  cases p with
  | flow z a =>
    rw [times_value,s.conserve,Int.mul_zero]
    exact Int.le_refl _
  | event q m a =>
    rw [times_value]
    simp only [value,Finite.cons,Finite.nil,s.run_eq q m,s.lam_eq,Int.neg_mul,Int.one_mul,
      Int.add_zero,Int.add_right_neg,Int.mul_zero,Int.le_refl]
  | fkm h m b =>
    simp only [value,Finite.cons,Finite.nil,s.lam_eq,Int.neg_mul]
    have := s.exterior_row h m b
    omega
  | exterior h m =>
    simp only [value,Finite.cons,Finite.nil,s.lam_eq,s.startVar_eq]
    have := s.persist_zero h m
    omega

#print axioms Insertion.Rows.balance_standard
end
end Insertion.Rows
