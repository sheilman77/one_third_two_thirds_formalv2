import NOTT.FirstBase
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening


def Children (r : Nat) := r=1 ∨ r=4

theorem child_test (l : 17≤j) :
    Cap (Delay.limit (↑j) 441600) 100000 150083 0 11136 (100000*↑j-136001) 0 := by
  refine ⟨by decide,by decide,by decide,?_,?_⟩ <;>
    unfold test lhs predFee endFee Delay.P Delay.Q Delay.limit <;> omega

namespace Scene
variable (s : Scene d r)
theorem children_info (v : Children r) :
    3≤d.length ∧ ExactlyTwo d r ∧ Future (digit s.R s.g) s.K d.length (·=1) := by
  have h := s.mode
  have q : 3≤d.length ∧ Start (digit s.R s.g) ∧ Remaining (digit s.R s.g) s.K 3 1 ∧
      Future (digit s.R s.g) s.K d.length (·=1) := by
    rcases v with rfl|rfl
    · cases h with | one l a b c => exact ⟨l,a,b,c⟩
    cases h with | four l a b _ c => exact ⟨by omega,a,b,c⟩
  obtain ⟨l,⟨a,b,c⟩,e,f⟩ := q
  refine ⟨l,⟨by unfold Children at v;omega,by omega,
    (s.letter (by omega)).trans a,(s.letter (by omega)).trans b,?_⟩,f⟩
  intro i y z
  rw [s.letter z]
  by_cases u : i=2
  · rw [u,c];decide
  have := e i (by omega) (s.valid z)
  omega

theorem child_limit (p : ExactlyTwo d r) (l : 3≤j) (w : j<s.K)
    (u : Sole s.R (s.g 0) (s.g j)) : j≤16 := by
  have m := s.first_max p
  have e := s.earliest_last u
  have z := s.positive
  have y := s.wait_range w (by omega)
  have t : j+1<s.K := by have := s.plenty;omega
  apply Nat.le_of_not_gt
  intro q
  have b := (s.child_miss p u (by omega : 2≤j-1) (by omega)).1
  have a := s.apart (by omega : j-1<j) w (fun h => s.distinct (by omega : 0<j-1)
      (by omega) ((u _).mp (digit_bit.mp h).2).symm)
  have k := s.delay (by omega : j-1<j) t a (u:=1000000) ⟨by decide,Or.inl rfl⟩
    (child_test q) (by omega) b
  have i := (s.bounds (by omega : j-1<s.K)).1
  rw [show (↑(j-1):Int)=↑j-1 by omega,Int.mul_sub,Int.mul_one,Int.sub_mul,
    Int.sub_mul] at i
  rw [Int.sub_mul,Int.mul_assoc] at k
  rw [Int.mul_assoc] at i
  omega

theorem child_point (v : Children r) :
    ∃ j, d.length≤j ∧ j<s.K ∧ j≤16 ∧ Sole s.R (s.g 0) (s.g j) := by
  obtain ⟨l,p,j,t,w,f⟩ := s.children_info v
  have e := (alone_iff s.prof w (by have := s.many;omega) (by omega)).mp f
  exact ⟨j,t,w,s.child_limit p (by omega) w e,e⟩

theorem persist_child (v : Children r) (u : z ∈ ideals d) (a : z.testBit 0=true) :
    s.start z≤40*s.stop z := by
  obtain ⟨n,p,_⟩ := s.children_info v
  obtain ⟨j,l,w,k,e⟩ := s.child_point v
  let x : Quota s.R s.g d.length := ⟨s.labels z,s.ideal u,s.known z⟩
  have y : ¬s.D (s.g j) := fun h => Nat.not_lt.mpr l ((named_iff s.prof s.room w).mp h)
  have t : Available s.R (Ideals.rest x.has) (s.g j) := by
    refine ⟨fun h => y (x.named _ h),?_⟩
    intro b c r
    apply c
    rw [(e b).mp r]
    exact (s.index (by omega)).mpr a
  have q := Score.catches s.world x y t
  have b : 1*(mean s.L (s.g j)+W s.R s.L (s.g j))≤40*↑s.L.length := by
    have u := (s.bounds w).2.1
    have d := (s.bounds w).2.2.1
    have z := s.positive
    rw [Int.add_mul,Int.mul_assoc 100] at u
    have c := Int.mul_le_mul_of_nonneg_right (show (↑j:Int)≤16 by omega) (Int.le_of_lt z)
    unfold Scene.H Scene.wait Scene.N at *
    omega
  have i := factor s.world s.positive (rest_below x.ideal) t (by decide : (0:Int)≤1) b
  rw [Int.one_mul] at i
  exact Int.le_trans i (Int.mul_le_mul_of_nonneg_left q (by decide))
end Scene

inductive ChildFlow (d : List Nat) (r : Nat) : Form → Prop
  | ext {z : Nat} (v : Children r) (u : z ∈ ideals d) (a : z.testBit 0=true) :
      ChildFlow d r [(startVar z,1),(lam z,-40)]

theorem child_flow (d : List Nat) (r : Nat) : Standard (ChildFlow d r) d r := by
  intro s _ h
  cases h with
  | ext v u a =>
    simp only [value,Finite.cons,Finite.nil,s.startVar_eq,s.lam_eq]
    have := s.persist_child v u a
    omega
#print axioms Insertion.Rows.child_flow
end
end Insertion.Rows
