import NOTT.DelaySteps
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


def childHeight (n : Nat) : Int := if n=9 then 9430000 else 800000*↑n+2250000

def ChildBound (j : Nat) (b h : Int) :=
  ∃ u v, Threshold j 1000000 1500830 u v ∧
    Cap (Delay.limit (↑j) (↑v)) 1000000 1500830 0 b h 0

def ChildTest (n j : Nat) :=
  ChildBound j 111360 (childHeight n+Ranked.outside (j-n)) ∨
  n<j ∧ ChildBound j 37160 (childHeight n+Ranked.outside (j-n)) ∧
    ∃ t, 907*t≤1000*(childHeight n+Ranked.outside (j-1-n)+441600)-93*3360000 ∧
      ChildBound j 111360 t

set_option maxHeartbeats 32000000 in
theorem child_table (l : 7≤n) (u : n≤9) (t : n≤j) (v : j≤16) : ChildTest n j := by
  rcases (show n=7 ∨ n=8 ∨ n=9 by omega) with rfl|rfl|rfl
  · rcases (show j=7 ∨ j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Or.inl ⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inr ⟨by decide,⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩, 9530066,by decide +kernel,⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
    · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Or.inl ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inr ⟨by decide,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩, 10412094,by decide +kernel,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
    · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inr ⟨by decide,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩, 11272072,by decide +kernel,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
    · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

#print axioms Insertion.Rows.child_table
end
end Insertion.Rows
