module

public import NOTT.Statement
public import NOTT.KProof.TreeTools

@[expose] public section

/- The only finite input is exclusion of the leaves of the original stopping
   rule. The deduction uses the reduction in TreeCover and the two cases of
   the counting proof in MainGap. -/
namespace NOTTKernel
open Insertion Insertion.Rank Insertion.Thirds Insertion.Ordinal
set_option autoImplicit false

theorem countBounds (ks : LogConcavity) (coverage : Excluded Tree.target)
    {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (ne : L ≠ []) (nonchain : ∃ x y, Apart R x y) :
    ∃ x y, Apart R x y ∧ L.length ≤ 3 * number L x y ∧ 3 * number L x y ≤ 2 * L.length := by
  classical
  by_cases t : Tight R
  · obtain ⟨x,y,d⟩ := nonchain
    have h := tight_exact t o w l x y d
    rw [count_eq, count_eq] at h
    unfold Exact at h
    refine ⟨x, y, d, ?_⟩
    unfold number
    omega
  obtain ⟨x,y,d,u,v⟩ := Tree.global (Thirds.input ks) Tree.expand coverage o w l ne t
  rw [tail_eq] at u v
  have a : ¬R x y := by intro h; rw [Thirds.cannot l h] at u; omega
  have b : ¬R y x := by intro h; rw [Thirds.cannot l h] at v; omega
  have total := Thirds.add l d
  rw [count_eq] at u v
  rw [count_eq, count_eq] at total
  refine ⟨x, y, ⟨d,a,b⟩, ?_⟩
  unfold number
  omega

#print axioms countBounds
end NOTTKernel
