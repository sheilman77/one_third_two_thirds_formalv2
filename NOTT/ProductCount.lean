import NOTT.FiniteCut
set_option backward.isDefEq.respectTransparency false

/- Exact finite sums under bijections and disjoint unions of fibres. -/
namespace Insertion.Ordinal
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D H U : α → Prop} {a b : α}
variable {K : Nat} {L : List (α → Int)}


variable {β γ : Type}

theorem reindex {xs : List α} {ys : List β}
    (dx : xs.Nodup) (dy : ys.Nodup) (p : α → β)
    (inj : ∀ i ∈ xs, ∀ j ∈ xs, p i=p j → i=j)
    (sur : ∀ y, y∈ys ↔ ∃ x∈xs, p x=y) (F : β → Int) :
    tally ys F=tally xs (fun x => F (p x)) := by
  rw [←mapped xs p F]
  have ok : (xs.map p).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ dx
    intro i j u v n e
    exact n (inj _ u _ v e)
  exact same_tally dy ok (by intro y;rw [List.mem_map];exact sur y) F

theorem pairs {xs : List α} {ys : List β} {zs : List γ}
    (dx : xs.Nodup) (dy : ys.Nodup) (dz : zs.Nodup) (p : α → β → γ)
    (inj : ∀ i ∈ xs, ∀ j ∈ ys, ∀ k ∈ xs, ∀ l ∈ ys, p i j=p k l → i=k ∧ j=l)
    (sur : ∀ z, z∈zs ↔ ∃ i∈xs, ∃ j∈ys, p i j=z) (F : γ → Int) :
    tally zs F=tally xs (fun x => tally ys (fun y => F (p x y))) := by
  let g := fun i => ys.map (p i)
  have once : (xs.flatMap g).Nodup := by
    apply distinct_flat dx
    · intro i h
      apply List.pairwise_map.mpr
      apply List.Pairwise.imp_of_mem _ dy
      intro j k q r n e
      exact n (inj i h j q i h k r e).2
    intro i u j v t a b
    obtain ⟨k,h,e⟩ := List.mem_map.mp a
    obtain ⟨l,s,f⟩ := List.mem_map.mp b
    exact (inj i u k h j v l s (e.trans f.symm)).1
  have cov : ∀ z, z∈zs ↔ z∈xs.flatMap g := by
    intro z
    simp only [g,List.mem_flatMap,List.mem_map,sur z]
  rw [same_tally dz once cov F,flat]
  exact equal fun i _ => mapped ys (p i) F

theorem sizes {xs ys : List α} (dx : xs.Nodup) (dy : ys.Nodup)
    (m : ∀ i, i∈xs ↔ i∈ys) : xs.length=ys.length := by
  have e := same_tally dx dy m (fun _ => 1)
  rw [const,const,Int.mul_one,Int.mul_one] at e
  omega

theorem exchange {β : Type} (A : List α) (B : List β)
    (w : Roster A) (v : Roster B) (p : α → β) (h : ∀ i j, p i=p j → i=j)
    (s : ∀ b, ∃ a, p a=b) (f : β → Int) :
    tally B f=tally A (fun i => f (p i)) :=
  reindex w.unique v.unique p (fun i _ j _ => h i j)
    (by intro b;obtain ⟨i,e⟩ := s b;exact ⟨fun _ => ⟨i,w.covers _,e⟩,fun _ => v.covers _⟩) f

#print axioms Insertion.Ordinal.reindex
#print axioms Insertion.Ordinal.pairs
end
end Insertion.Ordinal
