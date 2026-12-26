import NOTT.Peel
set_option backward.isDefEq.respectTransparency false

/- Preserve the absence of a removable initial block while adjoining
   as many greatest points as a finite test needs. -/
namespace Insertion.Ordinal
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D H U : α → Prop} {a b : α}
variable {K : Nat} {L : List (α → Int)}

open Rank.Cumulative Rank.Pad

theorem cap_roster (w : Roster A) : Roster (none::A.map some) := by
  constructor
  · apply List.nodup_cons.mpr
    constructor
    · simp
    exact List.pairwise_map.mpr (List.Pairwise.imp (fun n e => n (Option.some.inj e)) w.unique)
  intro i
  cases i with
  | none => simp
  | some i => exact List.mem_cons_of_mem _ (List.mem_map.mpr ⟨i,w.covers _,rfl⟩)

theorem cap_bias (N : Int) (b : Bias R L) : Bias (cap R) (L.map (fill N)) := by
  intro i j n p q
  cases i <;> cases j
  · exact False.elim (n rfl)
  · exact False.elim (q trivial)
  · exact False.elim (p trivial)
  · simp only [rare,pad,List.length_map]
    exact b _ _ (fun t => n (congrArg some t)) p q

theorem cap_reduced (b : Reduced R) : Reduced (cap R) := by
  refine ⟨⟨none,trivial⟩,?_⟩
  intro U h s
  let D := fun i => U (some i)
  have d : Front R D := fun i j => s (some i) (some j)
  apply b.2 D _ d
  rcases h with ⟨i,v⟩|⟨i,j,k,n,q,r,v,m⟩
  · cases i with
    | none =>
      obtain ⟨x,_⟩ := b.1
      exact False.elim (s none (some x) ((v _).mpr rfl) (by simp [v]))
    | some a =>
      left
      exact ⟨a,fun x => by simp [D,v]⟩
  have a := (v i).mpr (Or.inl rfl)
  have e := (v j).mpr (Or.inr (Or.inl rfl))
  have f := (v k).mpr (Or.inr (Or.inr rfl))
  have t := (m i k a f).mpr ⟨rfl,rfl⟩
  cases i with
  | none => exact False.elim t
  | some i =>
    cases j with
    | none => exact False.elim (r ((m _ _ a e).mp trivial).2)
    | some j =>
      cases k with
      | none => exact False.elim (n ((m _ _ e f).mp trivial).1.symm)
      | some k =>
        right
        refine ⟨i,j,k,fun z => n (congrArg some z),fun z => q (congrArg some z),
          fun z => r (congrArg some z),fun x => by simp [D,v],?_⟩
        intro x y g h
        simpa only [cap,Option.some.injEq] using m (some x) (some y) g h

theorem cap_step {n : Nat} (u : Eliminate (n+1)) : Eliminate n := by
  intro α R A L o w l ne b h p
  have len : (none::A.map some).length=A.length+1 := by simp
  have z : Enumerates (cap R) (↑(none::A.map some).length) (L.map (fill ↑A.length)) := by
    rw [len,Int.natCast_succ]
    exact Pad.all l (Int.ofNat_nonneg _)
  exact u (Pad.strict o) (cap_roster w) z (by simp [ne]) (cap_bias _ b) (cap_reduced h) (by omega)

theorem unpad {n : Nat} (u : Eliminate n) : Eliminate 0 := by
  induction n with
  | zero => exact u
  | succ n ih => exact ih (cap_step u)

def Balanced (L : List (α → Int)) :=
  ∃ x y, x≠y ∧ 3337*↑L.length<10000*(Law.ofPair L x y).P ∧
    3337*↑L.length<10000*(Law.ofPair L y x).P

theorem reduction {n : Nat} (u : Eliminate n) (o : Strict R) (w : Roster A)
    (l : Enumerates R (↑A.length) L) (ne : L ≠ []) (nott : ¬ Tight R) :
    Balanced L := by
  apply Classical.byContradiction
  intro no
  apply nott
  apply peel (unpad u) w o l ne
  intro x y d _ _
  by_cases t : rare L x y
  · exact Or.inl t
  right
  apply Classical.byContradiction
  intro z
  exact no ⟨x,y,d,Int.lt_of_not_ge t,Int.lt_of_not_ge z⟩

#check Insertion.Ordinal.reduction
#print axioms Insertion.Ordinal.cap_reduced
#print axioms Insertion.Ordinal.reduction
end
end Insertion.Ordinal
