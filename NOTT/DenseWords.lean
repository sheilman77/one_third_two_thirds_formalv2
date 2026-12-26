import NOTT.DenseClose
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

def DenseWord (d : List Nat) := d=[0,0,1,7,7,15,63,63,127] ∨ d=[0,0,1,7,15,31,63,63,127] ∨ d=[0,0,1,7,15,15,31,31,127]

theorem dense_0 : DenseShape [0,0,1,7,7,15,63,63,127] 6 := by
  refine ⟨⟨?_,?_⟩,by decide,?_,?_⟩
  · intro i l
    rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 by omega) with
        rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      decide
  · intro i l u
    rcases (show i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 by omega) with
        rfl|rfl|rfl|rfl|rfl|rfl <;>
      decide
  · intro i l u k v
    rcases (show i=6 ∨ i=7 ∨ i=8 by omega) with
        rfl|rfl|rfl <;>
      rcases (show k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 ∨ k=5 by omega) with
          rfl|rfl|rfl|rfl|rfl|rfl <;>
        decide
  · decide

theorem dense_1 : DenseShape [0,0,1,7,15,31,63,63,127] 4 := by
  refine ⟨⟨?_,?_⟩,by decide,?_,?_⟩
  · intro i l
    rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 by omega) with
        rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      decide
  · intro i l u
    rcases (show i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 by omega) with
        rfl|rfl|rfl|rfl|rfl|rfl <;>
      decide
  · intro i l u k v
    rcases (show i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 by omega) with
        rfl|rfl|rfl|rfl|rfl <;>
      rcases (show k=0 ∨ k=1 ∨ k=2 ∨ k=3 by omega) with
          rfl|rfl|rfl|rfl <;>
        decide
  · decide

theorem dense_2 : DenseShape [0,0,1,7,15,15,31,31,127] 4 := by
  refine ⟨⟨?_,?_⟩,by decide,?_,?_⟩
  · intro i l
    rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 by omega) with
        rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      decide
  · intro i l u
    rcases (show i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 by omega) with
        rfl|rfl|rfl|rfl|rfl|rfl <;>
      decide
  · intro i l u k v
    rcases (show i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 by omega) with
        rfl|rfl|rfl|rfl|rfl <;>
      rcases (show k=0 ∨ k=1 ∨ k=2 ∨ k=3 by omega) with
          rfl|rfl|rfl|rfl <;>
        decide
  · decide

theorem dense_word (e : DenseWord d) : ∃ n, DenseShape d n := by
  rcases e with rfl|rfl|rfl
  · exact ⟨_,dense_0⟩
  · exact ⟨_,dense_1⟩
  exact ⟨_,dense_2⟩

theorem DenseWord.bound {s : Scene d r} (e : DenseWord d) (v : r=7) (u : d.length=9)
    (a : NoSides d) : 1000000*s.H 8≤8985000*s.N := by
  obtain ⟨n,k⟩ := dense_word e
  obtain ⟨j,p⟩ := s.delayed v u (show Demand d 3 from ⟨Or.inl rfl,Or.inl a.1⟩)
  exact p.dense a k

#print axioms Insertion.Rows.DenseWord.bound
end
end Insertion.Rows
