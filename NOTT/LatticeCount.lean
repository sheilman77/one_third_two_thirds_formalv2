import NOTT.FourFunctions
import NOTT.IdealMonotone
set_option backward.isDefEq.respectTransparency false

/- Extension counts on ideals are log-supermodular. The same estimate
   holds for a time-weighted count in the larger ideal whenever its
   conditional mean increases with inclusion. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

theorem down_meet (d : Below R U) (e : Below R V) : Below R (meet U V) :=
  fun i j s r => ⟨d i j s.1 r,e i j s.2 r⟩

theorem down_join (d : Below R U) (e : Below R V) : Below R (join U V) :=
  fun i j s r => s.imp (fun p => d i j p r) (fun p => e i j p r)

theorem both (s : Ideals.Sub U V) : meet U V=U ∧ join U V=V := by
  constructor
  · exact funext (fun i => propext ⟨And.left,fun q => ⟨q,s i q⟩⟩)
  exact funext (fun i => propext ⟨fun a => a.elim (s i) id,Or.inr⟩)

theorem chain_mult {a b c d e f : Int}
    (p : 0<e) (q : 0≤a) (r : 0≤d) (x : a*f≤b*e) (y : e*c≤f*d) :
    a*c≤b*d := by
  apply Int.le_of_mul_le_mul_left _ p
  have s := Int.mul_le_mul_of_nonneg_left y q
  have t := Int.mul_le_mul_of_nonneg_right x r
  rw [show e*(a*c)=a*(e*c) by ipoly,show e*(b*d)=b*e*d by ipoly]
  rw [←Int.mul_assoc a f d] at s
  exact Int.le_trans s t

variable {E T : (α → Prop) → Int}
theorem lattice (c : Counter R A E) (u : Below R U) (v : Below R V) :
    E U * E V ≤ E (meet U V)*E (join U V) := by
  suffices ∀ n : Nat, ∀ H, card A H=n → Below R H →
    E H * E V ≤ E (meet H V)*E (join H V) from this _ _ rfl u
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro H len h
    by_cases b : ∃ a, H a ∧ ¬V a
    · obtain ⟨a,p,m⟩ := pick_peak c.strict c.roster v b
      have q : Peak R (join H V) a := by
        refine ⟨Or.inl p.1,?_⟩
        rintro i (s|s) t
        · exact p.2 i s t
        exact m (v a i s t)
      have jp : join (drop H a) V=drop (join H V) a := by
        funext i;apply propext
        exact ⟨fun k => k.elim (fun t => ⟨Or.inl t.1,t.2⟩)
            (fun t => ⟨Or.inr t,fun z => m (z ▸ t)⟩),
          fun k => k.1.imp_left (fun t => ⟨t,k.2⟩)⟩
      have mp : meet (drop H a) V=meet H V := by
        funext i;apply propext
        exact ⟨fun s => ⟨s.1.1,s.2⟩,fun s => ⟨⟨s.1,fun z => m (z ▸ s.2)⟩,s.2⟩⟩
      have z := ih (card A (drop H a)) (by have := card_drop c.roster p.1;omega)
        _ rfl (below_drop h p)
      rw [mp,jp,Int.mul_comm (E (meet H V))] at z
      have r := c.monotone (down_join h v) h (fun i t => Or.inl t) p.1
      rw [active q,active p] at r
      rw [Int.mul_comm (E (meet H V))]
      exact chain_mult (c.pos (below_drop h p)) (Int.le_of_lt (c.pos h))
        (Int.le_of_lt (c.pos (down_meet h v))) r z
    have s : Ideals.Sub H V := fun i t => Classical.byContradiction (fun f => b ⟨i,t,f⟩)
    rw [(both s).1,(both s).2]
    exact Int.le_refl _

theorem shifted (c : Counter R A E) (u : Below R U) (v : Below R V)
    (n : 0≤T (join U V)) (m : T U * E (join U V) ≤ T (join U V) * E U) :
    T U * E V ≤ E (meet U V)*T (join U V) := by
  have t := lattice c u v
  apply Int.le_of_mul_le_mul_left _ (c.pos (down_join u v))
  rw [show E (join U V)*(T U*E V)=T U*E (join U V)*E V by ipoly,
      show E (join U V)*(E (meet U V)*T (join U V))=T (join U V)*(E (meet U V)*E (join U V)) by ipoly]
  have k := Int.mul_le_mul_of_nonneg_right m (Int.le_of_lt (c.pos v))
  rw [Int.mul_assoc (T (join U V))] at k
  exact Int.le_trans k (Int.mul_le_mul_of_nonneg_left t n)

#print axioms Insertion.Cuts.lattice
#print axioms Insertion.Cuts.shifted
end
end Insertion.Cuts
