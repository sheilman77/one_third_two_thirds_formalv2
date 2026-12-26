import NOTT.TriadRank
import NOTT.TwoMinima
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Opening

namespace Scene
variable (s : Scene d r)
theorem valid_seven (v : r=7) : 3≤d.length ∧ Alone (digit s.R s.g) s.K := by
  have h := s.mode
  subst r
  cases h with | seven l g _ => exact ⟨l,g⟩

theorem no_label : Ideals.rest (s.labels 0)=full := by
  funext a;apply propext
  simp [Ideals.rest,labels,members,full]

theorem after_one (h : i<d.length) : skip (s.g i)=Ideals.rest (s.labels (2^i)) := by
  rw [skip,←s.no_label,s.enlarge h,Nat.zero_or]

theorem after_two (h : i<d.length) (k : j<d.length) :
    skip2 (s.g i) (s.g j)=Ideals.rest (s.labels (2^i ||| 2^j)) := by
  rw [skip2,s.after_one h,s.enlarge k]

theorem after_three (h : i<d.length) (l : j<d.length) (t : k<d.length) :
    skip3 (s.g i) (s.g j) (s.g k)=Ideals.rest (s.labels (2^i ||| 2^j ||| 2^k)) := by
  rw [skip3,s.after_two h l,s.enlarge t]

theorem three (v : r=7) :
    Near s.N (s.start 3) (s.start 5) (s.start 7) (s.H 0) (s.H 1) (s.H 2) := by
  obtain ⟨l,u⟩ := s.valid_seven v
  have q := s.plenty
  have z := s.many
  have g := (Tree.triad s.prof (by omega) u).ranks s.world
    (forbid s.prof s.world (by omega) u) (s.rare (by decide) (by omega))
    (s.rare (by decide) (by omega))
  have t : 0<d.length := by omega
  have m : 1<d.length := by omega
  have n : 2<d.length := by omega
  rw [s.after_two t m,s.after_two t n,s.after_three t m n] at g
  exact g
end Scene

inductive TriadRule (r : Nat) : Form → Prop
  | w5 (v : r=7) : TriadRule r [(T,9978),(startVar 5,-30000)]
  | h2 (v : r=7) : TriadRule r [(H 1,30000),(T,-70132)]
  | h3 (v : r=7) : TriadRule r [(H 2,30000),(T,-100220)]
  | h23 (v : r=7) : TriadRule r [(H 1,60000),(H 2,-30000),(T,-60330)]
  | m2 (v : r=7) : TriadRule r [(H 1,30000),(T,-60132),(startVar 5,-60000),(startVar 7,60000)]
  | m3 (v : r=7) : TriadRule r [(H 2,30000),(T,-80220),(startVar 3,-120000),(startVar 7,120000)]

theorem triad_standard (d : List Nat) (r : Nat) : Standard (TriadRule r) d r := by
  intro s _ h
  cases h <;> rename_i v <;>
    obtain ⟨_,_,_,_,_,_⟩ := (s.three v).bounds <;>
    simp only [value,Finite.cons,Finite.nil,H,s.count_rank,s.total,s.startVar_eq] <;> omega

#print axioms Insertion.Rows.triad_standard
end
end Insertion.Rows
