import NOTT.FourMax
set_option backward.isDefEq.respectTransparency false
/- Integer endpoints for all possible lengths and positions. -/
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

def sixBase (n : Nat) : Int :=
  if n=7 then 7958000 else if n=8 then 8688000 else if n=9 then 9418000
  else if n=10 then 10450000 else 10840000

def sixRate (n : Nat) : Int := if n=11 then 9 else 6

def SixBound (n j : Nat) (h : Int) :=
  ∃ u v, Threshold j 1000000 3245000 u v ∧
    Cap (Delay.limit (↑j) (↑v)) 1000000 3245000 0 180000 h (1000000*sixRate n)

def SixTest (n j : Nat) :=
  SixBound n j (sixBase n+Ranked.outside (j-n)) ∨
  (n=11 ∧ (j=12 ∨ j=13) ∧
    (∃ u v, Threshold j 1000000 3245000 u v ∧
      Cap (Delay.limit (↑j) (↑v)) 1000000 3245000 33370000000000 0
        (sixBase n+Ranked.outside (j-n)) 0) ∧
    SixBound n j (sixBase n+Ranked.outside (j-1-n)+760000))

theorem six_7 (a : 7≤j) (b : j≤25) : SixTest 7 j := by
  rcases (show j=7 ∨ j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Or.inl ⟨1000000,441600,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨4000000,452300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

theorem six_8 (a : 8≤j) (b : j≤25) : SixTest 8 j := by
  rcases (show j=8 ∨ j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Or.inl ⟨4000000,452300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

theorem six_9 (a : 9≤j) (b : j≤25) : SixTest 9 j := by
  rcases (show j=9 ∨ j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Or.inl ⟨5000000,458800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

theorem six_10 (a : 10≤j) (b : j≤25) : SixTest 10 j := by
  rcases (show j=10 ∨ j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Or.inl ⟨6000000,463500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

theorem six_11 (a : 11≤j) (b : j≤25) : SixTest 11 j := by
  rcases (show j=11 ∨ j=12 ∨ j=13 ∨ j=14 ∨ j=15 ∨ j=16 ∨ j=17 ∨ j=18 ∨ j=19 ∨ j=20 ∨ j=21 ∨ j=22 ∨ j=23 ∨ j=24 ∨ j=25 by omega) with
    rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Or.inl ⟨7000000,466800,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inr ⟨rfl,by decide,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,
      ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact Or.inr ⟨rfl,by decide,⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩,
      ⟨8000000,468900,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨10000000,472300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨14000000,475500,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩
  · exact Or.inl ⟨19000000,477300,by constructor <;> decide +kernel,by constructor <;> decide +kernel⟩

theorem six_table (l : 7≤n) (u : n≤11) (a : n≤j) (b : j≤25) : SixTest n j := by
  rcases (show n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 by omega) with rfl|rfl|rfl|rfl|rfl
  · exact six_7 a b
  · exact six_8 a b
  · exact six_9 a b
  · exact six_10 a b
  · exact six_11 a b
#print axioms Insertion.Rows.six_table
end
end Insertion.Rows
