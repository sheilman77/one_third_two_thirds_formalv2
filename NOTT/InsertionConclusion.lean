import NOTT.MeanOrder
import NOTT.AllRows

/- Main theorem of the insertion and spacing development. None of the
   interval, rectangle, endpoint, mesh or interpolation checks is a
   hypothesis. Hyp lists exactly the remaining external inputs. -/
namespace Insertion.Rank.Hyp
open Finite One Tables
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option Elab.async false

variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {i j : α} (h : Hyp R N L)
include h

theorem prices (a : mean L i < mean L j) (ij : ¬R i j) :
    Pair.Results (Pair.data R N L i j) := by
  obtain ⟨ne,ji,v⟩ := h.orientation a
  have s := h.setup ne ij ji v
  have p := Pair.paid (fun _ m => all_unordered m) h.strict h.lists ne ij ji s
  exact Pair.obtain_results h.strict h.lists h.nonempty ne ij ji s p

theorem both_cases (a : mean L i < mean L j) :
    (R i j ∧ Ordered (Pair.data R N L i j) ∧
      max (W R L i) (W R L j) ≤ mean L j - mean L i) ∨
    (¬R i j ∧ ¬R j i ∧ Pair.Results (Pair.data R N L i j)) := by
  by_cases ij : R i j
  · have t := Pair.wait_gap h.strict h.lists ij
    rw [Pair.D_eq] at t
    exact Or.inl ⟨ij,Pair.comparable h.strict h.lists ij,t⟩
  · exact Or.inr ⟨ij,(h.orientation a).2.1,h.prices a ij⟩

theorem slope (a : mean L i < mean L j) (ij : ¬R i j) :
    (4988*(Law.ofPair L i j).b+975*(Law.ofPair L i j).P)*↑L.length ≤
      10000*(Law.ofPair L i j).b*(mean L j-mean L i) := by
  have f := (h.prices a ij).slope
  simpa only [Pair.data,Period.Slope,Pair.S_eq,Pair.D_eq,mean] using f

theorem ratio (a : mean L i < mean L j) :
    9*max (W R L i) (W R L j) ≤ 100*(mean L j-mean L i) := by
  rcases h.both_cases a with ⟨_,_,q⟩|⟨_,_,p⟩
  · omega
  · have u := p.gaps.ratio
    simpa only [Spacing.Vmax,Pair.data,Pair.D_eq,mean] using u

theorem separation (a : mean L i < mean L j) :
    13293*↑L.length ≤ 20000*(mean L j-mean L i) ∧
    10000*(Law.ofPair L i j).P ≤ 3337*↑L.length ∧
    9*max (W R L i) (W R L j) ≤ 100*(mean L j-mean L i) :=
  ⟨h.floor a,(h.orientation a).2.2,h.ratio a⟩

#print axioms Insertion.Rank.Hyp.prices
#print axioms Insertion.Rank.Hyp.both_cases
#print axioms Insertion.Rank.Hyp.separation
end Insertion.Rank.Hyp
