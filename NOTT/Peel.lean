import NOTT.FrontProduct
import NOTT.Discrete
set_option backward.isDefEq.respectTransparency false

/- Contrary bias passes to every final ordinal summand. The exception
   class is defined by successively prefixing singleton or C1+C2 blocks. -/
namespace Insertion.Ordinal
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D H U : α → Prop} {a b : α}
variable {K : Nat} {L : List (α → Int)}

open Rank.Cumulative

def IsBlock (R : α → α → Prop) (D : α → Prop) : Prop :=
  (∃ a, ∀ i, D i ↔ i=a) ∨
  ∃ a b c, a≠b ∧ a≠c ∧ b≠c ∧
    (∀ i, D i ↔ i=a ∨ i=b ∨ i=c) ∧
    ∀ i j, D i → D j → (R i j ↔ i=a ∧ j=c)

theorem block_mem (p : IsBlock R D) : ∃ x, D x := by
  rcases p with ⟨a,e⟩|⟨a,b,c,_,_,_,e,_⟩
  · exact ⟨a,(e _).mpr rfl⟩
  exact ⟨a,(e _).mpr (Or.inl rfl)⟩

inductive Tight : {α : Type} → (α → α → Prop) → Prop
  | empty {α : Type} {R : α → α → Prop} (h : ∀ _ : α, False) : Tight R
  | block {α : Type} {R : α → α → Prop} {D : α → Prop}
      (h : IsBlock R D) (s : Front R D)
      (rest : Tight (onPart R (complement D))) : Tight R

def Reduced (R : α → α → Prop) : Prop :=
  (∃ _ : α, True) ∧ ∀ D, IsBlock R D → ¬Front R D

theorem rare_after (s : Front R D) (w : Roster A) (o : Strict R)
    (l : Enumerates R (↑A.length) L)
    {P : List (Subtype D → Int)} {Q : List (Tail D → Int)}
    (u : Enumerates (onPart R D) (↑(card A D)) P) (ne : P≠[])
    (v : Enumerates (onPart R (complement D)) (↑(card A (complement D))) Q)
    {i j : Tail D} (h : rare L i.val j.val) : rare Q i j := by
  have m : 0 < (↑P.length:Int) := by have := List.length_pos_iff.mpr ne;omega
  have e := sum_product s w o l u v (fun _ => 1)
  simp only [const,Int.mul_one] at e
  have d : (Law.ofPair L i.val j.val).P=↑P.length*(Law.ofPair Q i j).P := by
    simp only [Law.P,Law.tail,Law.ofPair,mapped,Rank.One.V]
    rw [sum_product s w o l u v]
    simp only [merge,dif_neg (show ¬D i.val from i.property),
      dif_neg (show ¬D j.val from j.property),show ∀ a b c : Int, a+c-(b+c)=a-b by intros;omega,const]
  rw [rare,d,e,Int.mul_left_comm 10000,Int.mul_left_comm 3337] at h
  exact Int.le_of_mul_le_mul_left h m

theorem subenum (o : Strict R) (w : Roster A) (D : α → Prop) :
    ∃ B : List (Subtype D), Roster B ∧ B.length=card A D ∧
    ∃ E, Enumerates (onPart R D) (↑(card A D)) E ∧ E≠[] := by
  obtain ⟨B,g,k⟩ := subset_roster w D
  obtain ⟨E,f,n⟩ := enumerate B g (part_strict o D)
  rw [k] at f
  exact ⟨B,g,k,E,f,n⟩

theorem tail_bias (s : Front R D) (w : Roster A) (o : Strict R)
    (l : Enumerates R (↑A.length) L) (b : Bias R L)
    {Q : List (Tail D → Int)}
    (v : Enumerates (onPart R (complement D)) (↑(card A (complement D))) Q) :
    Bias (onPart R (complement D)) Q := by
  obtain ⟨_,_,_,P,u,ne⟩ := subenum o w D
  intro i j n r t
  exact (b i.val j.val (fun e => n (Subtype.ext e)) r t).imp
    (rare_after s w o l u ne v) (rare_after s w o l u ne v)

def Eliminate (n : Nat) : Prop :=
  ∀ {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)},
  Strict R → Roster A → Enumerates R (↑A.length) L → L≠[] →
  Bias R L → Reduced R → n≤A.length → False

theorem peel (base : Eliminate 0) (w : Roster A) (o : Strict R)
    (l : Enumerates R (↑A.length) L) (ne : L≠[]) (b : Bias R L) : Tight R := by
  suffices ∀ n : Nat, ∀ {β : Type} {S : β → β → Prop} {B : List β} {E : List (β → Int)},
      B.length=n → Roster B → Strict S → Enumerates S (↑B.length) E →
      E≠[] → Bias S E → Tight S from this A.length rfl w o l ne b
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro β S B E h g p z u v
    by_cases t : ∃ x : β, True
    · by_cases k : ∃ D, IsBlock S D ∧ Front S D
      · obtain ⟨D,d,f⟩ := k
        obtain ⟨a,e⟩ := block_mem d
        obtain ⟨C,c,q,J,j,ne⟩ := subenum p g (complement D)
        have r := tail_bias f g p z v j
        rw [←q] at j
        have := positive_size g e
        have := card_compl B D
        exact Tight.block d f (ih C.length (by omega) rfl c (part_strict p _) j ne r)
      exact False.elim (base p g z u v ⟨t,fun D y x => k ⟨D,y,x⟩⟩ (Nat.zero_le _))
    exact Tight.empty (fun i => t ⟨i,trivial⟩)

#print axioms Insertion.Ordinal.tail_bias
#print axioms Insertion.Ordinal.peel
end
end Insertion.Ordinal
