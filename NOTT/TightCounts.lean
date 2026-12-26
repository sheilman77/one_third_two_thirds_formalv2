import NOTT.ThirdCounts
set_option backward.isDefEq.respectTransparency false
/- Exact one-third versus two-thirds counts for every incomparable pair
   of an exceptional ordinal sum, even with arbitrarily many blocks. -/
namespace Insertion.Thirds
open Rank Finite Ideals Classical Ordinal
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {L : List (α → Int)} {a b c x y : α}

variable {P : List (Subtype D → Int)} {Q : List (Tail D → Int)}
variable (s : Front R D) (w : Roster A) (o : Strict R)
  (l : Enumerates R (↑A.length) L)
  (u : Enumerates (onPart R D) (↑(card A D)) P)
  (v : Enumerates (onPart R (complement D)) (↑(card A (complement D))) Q)
include s w o l u v in
theorem left_count (i j : Subtype D) :
    before L i.val j.val=↑Q.length*before P i j := by
  rw [before,before,sum_product s w o l u v]
  simp only [merge,dif_pos i.property,dif_pos j.property,const,scale]

include s w o l u v in
theorem right_count (i j : Tail D) :
    before L i.val j.val=↑P.length*before Q i j := by
  rw [before,before,sum_product s w o l u v]
  simp only [merge,dif_neg (show ¬D i.val from i.property),
    dif_neg (show ¬D j.val from j.property),Int.add_lt_add_iff_right,const]

include s w o l u v in
theorem combine (p : AllExact (onPart R D) P)
    (q : AllExact (onPart R (complement D)) Q) : AllExact R L := by
  have e := sum_product s w o l u v (fun _ => 1)
  simp only [const,Int.mul_one] at e
  intro x y h
  rw [e]
  by_cases a : D x
  · have b : D y := Classical.byContradiction (fun t => h.2.1 (s _ _ a t))
    let i : Subtype D := ⟨x,a⟩
    let j : Subtype D := ⟨y,b⟩
    rw [left_count s w o l u v i j,left_count s w o l u v j i,
      Int.mul_comm (↑P.length:Int)]
    exact (p i j ⟨fun t => h.1 (congrArg Subtype.val t),h.2⟩).mul _
  have b : ¬D y := fun t => h.2.2 (s _ _ t a)
  let i : Tail D := ⟨x,a⟩
  let j : Tail D := ⟨y,b⟩
  rw [right_count s w o l u v i j,right_count s w o l u v j i]
  exact (q i j ⟨fun t => h.1 (congrArg Subtype.val t),h.2⟩).mul _

theorem tight_exact (tight : Tight R) (ord : Strict R) (ro : Roster A)
    (ls : Enumerates R (↑A.length) L) : AllExact R L := by
  induction tight with
  | empty none => exact fun x => False.elim (none x)
  | @block β S H hd front _ ih =>
    obtain ⟨_,_,_,U,p,_⟩ := subenum ord ro H
    obtain ⟨B,t,e,V,q,_⟩ := subenum ord ro (complement H)
    refine combine front ro ord ls p q (block_exact hd ro p) ?_
    rw [←e] at q
    exact ih (part_strict ord _) t q

#check Insertion.Thirds.tight_exact
#print axioms Insertion.Thirds.tight_exact
end
end Insertion.Thirds
