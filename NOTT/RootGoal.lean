import NOTT.StopList
import NOTT.FirstLeaf
set_option backward.isDefEq.respectTransparency false
/- Interface to the existing terminal proof and the outstanding obligations. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

open Ordinal

theorem fixed_pred (p : Profile R K L g) (u : i<K) (l : j<i)
    (z : digit R g i = 2^j) (x : α) : R x (g i) ↔ x=g j := by
  obtain ⟨b,v,rfl⟩ := p.cover x
  have h : R (g b) (g i) ↔ (digit R g i).testBit b=true :=
    ⟨fun a => digit_bit.mpr ⟨increasing p v a,a⟩,fun a => (digit_bit.mp a).2⟩
  rw [h,z,Nat.testBit_two_pow,decide_eq_true_eq]
  exact ⟨fun e => congrArg g e.symm,fun e => (inject p v (by omega) e).symm⟩

theorem known : Impossible ([0,0,2],3) := by
  intro α R A L g w p _ k _ d v
  change word (digit R g) 3=[0,0,2] at d
  simp only [word,List.nil_append,List.cons_append,List.cons.injEq,
    and_true] at d
  have a : 3≤A.length := by omega
  apply Pilot.mode3 w p a (D:=named g 3)
  refine ⟨rfl,(minimal_iff p).mp d.1,(minimal_iff p).mp d.2.1,
      fixed_pred p (i:=2) (j:=1) (by omega) (by decide) d.2.2,?_⟩
  intro x t
  obtain ⟨j,u,rfl⟩ := p.cover x
  have l : 3≤j := Nat.le_of_not_lt (fun b => t ⟨j,b,rfl⟩)
  change Valid (digit R g) A.length 3 3 at v
  have y : 1 ≤ digit R g j := by cases v with | done rem => exact rem _ l u
  apply Classical.byContradiction
  intro no
  have b := (minimal_iff p (i:=j)).mpr (fun z h => no ⟨z,h⟩)
  omega

def RemainingGoals := ∀ k ∈ target, k≠([0,0,2],3) → Impossible k

theorem from_remaining (ks : KahnSaks) (rest : RemainingGoals)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Tight R) : Balanced L := by
  apply global ks expand _ o w l ne nott
  intro t v
  by_cases eq : t=([0,0,2],3)
  · subst t;exact known
  exact rest t v eq

#check Insertion.Tree.from_remaining
#print axioms Insertion.Tree.known
#print axioms Insertion.Tree.from_remaining
end
end Insertion.Tree
