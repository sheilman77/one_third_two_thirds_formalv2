import NOTT.FiniteCut
set_option backward.isDefEq.respectTransparency false

/- The Boolean lattice on a roster, with each subset represented once.
   All weights in the association argument are integers. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

def empty (_ : α) := False
def put (a : α) (U : α → Prop) := fun i => U i ∨ i=a
def meet (U V : α → Prop) := fun i => U i ∧ V i
def join (U V : α → Prop) := fun i => U i ∨ V i

def sets : List α → List (α → Prop)
  | [] => [empty]
  | a::xs => sets xs ++ (sets xs).map (put a)

theorem supp (h : U ∈ sets A) (p : U a) : a ∈ A := by
  induction A generalizing U with
  | nil =>
    rw [sets,List.mem_singleton] at h
    subst U;contradiction
  | cons b xs ih =>
    rw [sets,List.mem_append,List.mem_map] at h
    rcases h with t|⟨V,v,rfl⟩
    · exact List.mem_cons_of_mem _ (ih t p)
    exact List.mem_cons.mpr (Or.symm (p.imp (ih v) id))

theorem put_drop (n : ¬ U a) : drop (put a U) a=U := by
  funext x;apply propext
  exact ⟨fun h => h.1.resolve_right h.2,fun p => ⟨Or.inl p,fun e => n (e ▸ p)⟩⟩

theorem drop_put (t : U a) : put a (drop U a)=U := by
  funext x;apply propext
  constructor
  · rintro (h|rfl)
    · exact h.1
    exact t
  intro h
  by_cases e : x=a
  · exact Or.inr e
  exact Or.inl ⟨h,e⟩

theorem included (h : ∀ a, U a → a ∈ A) : U ∈ sets A := by
  induction A generalizing U with
  | nil =>
    have e : U=empty := by funext i;apply propext;exact ⟨fun u => by have := h i u;contradiction,False.elim⟩
    exact List.mem_singleton.mpr e
  | cons a xs ih =>
    rw [sets,List.mem_append,List.mem_map]
    by_cases p : U a
    · exact Or.inr ⟨drop U a,ih (fun i v => (List.mem_cons.mp (h i v.1)).resolve_left v.2),
        drop_put p⟩
    exact Or.inl (ih (fun i v => (List.mem_cons.mp (h i v)).resolve_left (fun q => p (q ▸ v))))

theorem distinct (d : A.Nodup) : (sets A).Nodup := by
  induction A with
  | nil => simp [sets]
  | cons a xs ih =>
    obtain ⟨v,w⟩ := List.nodup_cons.mp d
    rw [sets]
    apply List.pairwise_append.mpr
    refine ⟨ih w,?_,?_⟩
    · apply List.pairwise_map.mpr
      apply List.Pairwise.imp_of_mem _ (ih w)
      intro U V hu hv n e
      exact n ((put_drop (a:=a) (U:=U) (fun t => v (supp hu t))).symm.trans
        ((congrArg (fun B => drop B a) e).trans (put_drop (fun t => v (supp hv t)))))
    intro U hu V hv e
    obtain ⟨W,_,rfl⟩ := List.mem_map.mp hv
    exact v (supp hu (e.symm ▸ (show put a W a from Or.inr rfl)))

def squash (a : α) (f : (α → Prop) → Int) := fun U => f U + f (put a U)

theorem unfold_sum (a : α) (f : (α → Prop) → Int) :
    tally (sets (a::A)) f = tally (sets A) (squash a f) := by
  rw [sets,Finite.append,mapped]
  exact (plus _ _ _).symm

#print axioms Insertion.Cuts.distinct
end
end Insertion.Cuts
