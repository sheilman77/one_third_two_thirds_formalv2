import NOTT.MainGap
set_option backward.isDefEq.respectTransparency false
/- Removing the initial block of a tight sum preserves any antichain
   of size three. A single block cannot contain such an antichain. -/
namespace Insertion.Thirds
open Rank Finite Ideals Classical Ordinal
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {L : List (α → Int)} {a b c x y : α}

open Rows.Graph
def Wide (R : α → α → Prop) := ∃ a b c, Apart R a b ∧ Apart R a c ∧ Apart R b c

theorem tight_narrow (t : Tight R) : ¬Wide R := by
  induction t with
  | empty none =>
    rintro ⟨i,_⟩
    exact none i
  | @block β S H block front _ ih =>
    rintro ⟨i,j,k,p,q,r⟩
    have same : ∀ {u v}, Apart S u v → (H u ↔ H v) := by
      intro u v e
      exact ⟨fun x => byContradiction (fun y => e.2.1 (front _ _ x y)),
        fun y => byContradiction (fun x => e.2.2 (front _ _ y x))⟩
    by_cases b : H i
    · have d := (same p).mp b
      have f := (same q).mp b
      rcases block with ⟨x,m⟩|⟨x,y,z,_,_,_,m,h⟩
      · exact p.1 (((m _).mp b).trans ((m _).mp d).symm)
      have e := (m i).mp b
      have g := (m j).mp d
      have a := (m k).mp f
      simp only [Apart,h i j b d,h i k b f,h j k d f,h k j f d,h j i d b,h k i f b] at p q r
      rcases e with e|e|e <;> rcases g with g|g|g <;> rcases a with a|a|a <;>
        subst i <;> subst j <;> subst k <;> simp_all
    have d : ¬H j := fun u => b ((same p).mpr u)
    have f : ¬H k := fun u => b ((same q).mpr u)
    exact ih ⟨⟨i,b⟩,⟨j,d⟩,⟨k,f⟩,⟨fun e => p.1 (congrArg Subtype.val e),p.2⟩,
      ⟨fun e => q.1 (congrArg Subtype.val e),q.2⟩,⟨fun e => r.1 (congrArg Subtype.val e),r.2⟩⟩

theorem width_three_or_more (ks : KahnSaks) {xs : List Evidence} (ok : check xs=true)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (wide : Wide R) : ∃ x y, Apart R x y ∧
      3337*L.length < 10000*number L x y ∧ 3337*L.length < 10000*number L y x :=
  (nott_gap ks ok o w l).mp (fun t => tight_narrow t wide)

#check Insertion.Thirds.width_three_or_more
#print axioms Insertion.Thirds.tight_narrow
#print axioms Insertion.Thirds.width_three_or_more
end
end Insertion.Thirds
