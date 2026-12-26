import NOTT.ChildErasure
import NOTT.DelayBonus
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

def sharp (j : Nat) : Int := 8850000+Ranked.outside (j-9)
def raised (v : Nat) : Int := (1000*(sharp v+441600)-93*3360000)/907

theorem sharp_raised (v : Nat) : 907*raised v≤1000*(sharp v+441600)-93*3360000 := by
  unfold raised
  omega

theorem sole_test (l : 10≤j) (u : j≤16) :
    ∃ b, ChildBound j b (raised (j-1)) ∧
      3360000<raised (j-1) ∧ 3337*1000000000000≤6663*(raised (j-1)-3360000)*b := by
  rcases (show j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨76582,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩
  · exact ⟨68866,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩
  · exact ⟨62259,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩
  · exact ⟨55486,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩
  · exact ⟨50994,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩
  · exact ⟨46198,⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩
  · exact ⟨42910,⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,by decide +kernel,by decide +kernel⟩

theorem earlier_test (l : 9≤k) (h : k<j-1) (u : j≤16) :
    ChildBound j 37160 (raised k+Ranked.outside (j-1-k)) := by
  rcases (show j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl
  · rcases (show k=9 by omega) with rfl <;>
      exact ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show k=9 ∨ k=10 by omega) with rfl|rfl <;>
      exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show k=9 ∨ k=10 ∨ k=11 by omega) with rfl|rfl|rfl <;>
      exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show k=9 ∨ k=10 ∨ k=11 ∨ k=12 by omega) with rfl|rfl|rfl|rfl <;>
      exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show k=9 ∨ k=10 ∨ k=11 ∨ k=12 ∨ k=13 by omega) with rfl|rfl|rfl|rfl|rfl <;>
      exact ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · rcases (show k=9 ∨ k=10 ∨ k=11 ∨ k=12 ∨ k=13 ∨ k=14 by omega) with rfl|rfl|rfl|rfl|rfl|rfl <;>
      exact ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

theorem clean_test (l : 9≤j) (u : j≤16) :
    ChildBound j 0 (sharp j) ∨
    (10≤j ∧
      (∃ a b, Threshold j 1000000 1500830 a b ∧
        Cap (Delay.limit (↑j) (↑b)) 1000000 1500830 33370000000000 0 (sharp j) 0) ∧
      ∃ h, 907*h≤1000*(sharp (j-1)+441600)-93*3861000 ∧ ChildBound j 0 h) := by
  rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 by omega) with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inr ⟨by decide,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,
      9848431,by decide +kernel,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact Or.inr ⟨by decide,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,
      10581231,by decide +kernel,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
#print axioms Insertion.Rows.clean_test
#print axioms Insertion.Rows.earlier_test
end
end Insertion.Rows
