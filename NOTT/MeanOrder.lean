import NOTT.SpanResults

/- The only distributional assumptions used in the incomparable
   case are the two-sided bias, Kahn--Saks and the right derivative
   inequality of Appendix A, for the chosen orientation. -/
namespace Insertion.Rank
open Finite One
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 22000

def mean {α : Type} (L : List (α → Int)) (i : α) := tally L (fun f => f i)
def rare {α : Type} (L : List (α → Int)) (i j : α) :=
  10000*(Law.ofPair L i j).P ≤ 3337*↑L.length

structure Hyp {α : Type} (R : α → α → Prop) (N : Int) (L : List (α → Int)) : Prop where
  strict : Strict R
  lists : Enumerates R N L
  nonempty : L ≠ []
  ks : KahnSaks
  biased : ∀ i j, i ≠ j → ¬R i j → ¬R j i → rare L i j ∨ rare L j i
  tangent : ∀ i j, i ≠ j → ¬R i j → ¬R j i → rare L i j → Derivative (Law.ofPair L i j)

namespace Hyp
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
variable {i j : α} (h : Hyp R N L)
include h

theorem size : 0 < (L.length:Int) := by
  have q : L.length ≠ 0 := fun v => h.nonempty (List.length_eq_zero_iff.mp v)
  omega

theorem setup (ne : i ≠ j) (ij : ¬R i j) (ji : ¬R j i)
    (s : rare L i j) : (Law.ofPair L i j).Setup :=
  Law.ofPair_setup h.strict h.lists h.nonempty ne ij ji
    (ratios h.strict h.lists ij ji (h.ks h.strict h.lists i j ne)
      (h.ks h.strict h.lists j i (Ne.symm ne)) (h.tangent i j ne ij ji s)) s

theorem compar (p : R i j) : (L.length:Int) ≤ mean L j-mean L i := by
  have w : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
  have a := at_least_one h.strict w i
  have b := Pair.wait_gap h.strict h.lists p
  rw [Pair.D_eq] at b
  unfold mean
  omega

theorem increasing (ne : i ≠ j) (ij : ¬R i j) (ji : ¬R j i)
    (s : rare L i j) : 13293*↑L.length ≤ 20000*(mean L j-mean L i) := by
  have f := (Period.global (h.setup ne ij ji s)
    (Pair.distance_two h.strict h.lists ne ij ji)).2
  rwa [Period.Floor,Pair.S_eq,Pair.D_eq] at f

theorem separate (ne : i ≠ j) : mean L i ≠ mean L j := by
  have t := h.size
  by_cases v : R i j
  · have := h.compar v;omega
  by_cases u : R j i
  · have := h.compar u;omega
  rcases h.biased i j ne v u with a|a
  · have := h.increasing ne v u a;omega
  · have := h.increasing (Ne.symm ne) u v a;omega

theorem orientation (a : mean L i < mean L j) :
    i ≠ j ∧ ¬R j i ∧ rare L i j := by
  have t := h.size
  have ne : i ≠ j := by intro e;subst j;omega
  have ji : ¬R j i := fun v => by have := h.compar v;omega
  refine ⟨ne,ji,?_⟩
  by_cases ij : R i j
  · have p : (Law.ofPair L i j).P=0 := by
      simp only [Law.P,Law.tail,Law.ofPair,mapped]
      refine Eq.trans ?_ (Finite.zero L)
      apply equal
      intro f hf
      have v := ((h.lists.exactList f).mp hf).respects ij
      rw [V,if_neg (by omega)]
    unfold rare;rw [p];omega
  rcases h.biased i j ne ij ji with u|u
  · exact u
  · have := h.increasing (Ne.symm ne) ji ij u
    omega

theorem respects (p : R i j) : mean L i < mean L j := by
  have := h.size;have := h.compar p;omega

theorem floor (a : mean L i < mean L j) :
    13293*↑L.length ≤ 20000*(mean L j-mean L i) := by
  obtain ⟨n,v,k⟩ := h.orientation a
  by_cases p : R i j
  · have := h.compar p;omega
  exact h.increasing n p v k

theorem waits (i : α) :
    (L.length:Int) ≤ W R L i ∧ (L.length:Int)*↑L.length ≤ M R L i*(2*W R L i-↑L.length) ∧
    M R L i*W R L i ≤ (L.length:Int)*↑L.length ∧
    ∀ k : Nat, W R L i*(W R L i-Pair.capped R L i (k+1)) ≤
      (W R L i-↑L.length)*(W R L i-Pair.capped R L i k) := by
  have w : Enumerates R (N-1+1) L := by rw [Int.sub_add_cancel];exact h.lists
  have v := Clone.concavity h.ks h.strict h.lists h.nonempty i
  exact ⟨at_least_one h.strict w i,reciprocal h.strict w i,
    Wait.mass_upper h.strict h.lists v,Wait.ratios h.strict h.lists v⟩

#print axioms Insertion.Rank.Hyp.separate
#print axioms Insertion.Rank.Hyp.orientation
#print axioms Insertion.Rank.Hyp.waits
end Hyp
end Insertion.Rank
