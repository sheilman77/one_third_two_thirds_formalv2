module

public import NOTT.KProof.Search

@[expose] public section

/- The certified roots at each level are kept in order. The following lemmas
   allow the kernel to check small pieces of the expansion independently. -/
namespace NOTTKernel
open Insertion.Tree
set_option autoImplicit false

def Covers (n : Nat) (roots keys : List Node) : Prop :=
  roots.flatMap (leaves quick n) = keys

theorem concatenate {n : Nat} {a b c d : List Node}
    (h : Covers n a b) (g : Covers n c d) : Covers n (a ++ c) (b ++ d) := by
  unfold Covers at *
  rw [List.flatMap_append, h, g]

theorem splitNode (k : Node) {n : Nat} {roots keys : List Node}
    (sub : Covers n roots keys) (go : quick k = true)
    (exactChildren : children k.1 k.2 = roots) : Covers (n+1) [k] keys := by
  unfold Covers at *
  rw [List.flatMap_cons, List.flatMap_nil, List.append_nil, leaves, if_pos go, exactChildren]
  exact sub

theorem finishCoverage {keys : List Node} (h : Covers 10 [([0],0)] keys) :
    target = keys := by
  unfold Covers at h
  rw [List.flatMap_cons, List.flatMap_nil, List.append_nil] at h
  rw [quick_eq] at h
  exact h

def Excluded (keys : List Node) : Prop := ∀ k ∈ keys, Impossible k

theorem empty : Excluded [] := by
  intro _ h
  cases h

theorem prepend {k : Node} {ks : List Node} (a : Impossible k) (b : Excluded ks) :
    Excluded (k :: ks) := by
  intro x h
  rcases List.mem_cons.mp h with rfl | hx
  · exact a
  · exact b x hx

theorem combine {a b : List Node} (ha : Excluded a) (hb : Excluded b) :
    Excluded (a ++ b) := by
  intro k h
  rcases List.mem_append.mp h with h | h
  · exact ha k h
  · exact hb k h

end NOTTKernel
