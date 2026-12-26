import NOTT.Rename
import NOTT.Enumerate

/- Derive log-concavity of the survival counts of the wait directly
   from an instance of Kahn--Saks on a poset with one extra point. -/
namespace Insertion

def KahnSaks : Prop := ∀ {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)},
  Rank.Strict R → Rank.Enumerates R N L → ∀ i j : α, i ≠ j → KS (Law.ofPair L i j)

namespace Rank
open One Finite Placement
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 18000

noncomputable def survival {α : Type} (R : α → α → Prop) (L : List (α → Int))
    (x : α) (i : Int) := tally L (fun f => if i ≤ wait R f x then 1 else 0)

namespace Clone
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)} {x : α}

def rel (R : α → α → Prop) (x : α) : Option α → Option α → Prop
 | none,none => False
 | some i,none => R i x
 | none,some j => j=x ∨ R x j
 | some i,some j => R i j

theorem strict (ord : Strict R) (x : α) : Strict (rel R x) := by
  constructor
  · intro i;cases i
    · exact id
    · exact ord.irrefl _
  · intro i j k h t
    cases i <;> cases j <;> cases k <;> simp only [rel] at *
    all_goals try contradiction
    · rcases h with rfl|h
      · exact ord.irrefl _ t
      · exact ord.irrefl _ (ord.trans h t)
    · right
      rcases h with rfl|h
      · exact t
      · exact ord.trans h t
    · rcases t with rfl|t
      · exact h
      · exact ord.trans h t
    · exact ord.trans h t
    · exact ord.trans h t

abbrev RestOf (α : Type) := Rest (none : Option α)
def mark (i : α) : RestOf α := ⟨some i,by simp⟩

def names (α : Type) : Rename α (RestOf α) where
  toOld := fun i => i.val.get (by
    obtain ⟨_|a,h⟩ := i
    · contradiction
    · rfl)
  toNew := mark
  left := by intro i;rfl
  right := by
    rintro ⟨_|a,h⟩
    · contradiction
    · rfl

theorem old (R : α → α → Prop) (x : α) :
    induced (rel R x) none = (names α).ren R := by
  funext i j
  obtain ⟨_|a,h⟩ := i
  · contradiction
  obtain ⟨_|b,t⟩ := j
  · contradiction
  rfl

variable {e : RestOf α → Int}

theorem size (g : Listing (induced (rel R x) none) N e)
    (X : Slots (rel R x) N e) :
    ↑(count X) = wait R ((names α).back e) x ∧ X.hi=e (mark x)+1 := by
  have h : Lower R id ((names α).back e) x X.lo := by
    refine ⟨X.lower.floor,fun i t => X.lower.bounds (mark i) t,?_⟩
    rcases X.lower.hit with k|⟨i,v,k⟩
    · left;exact k
    obtain ⟨_|a,t⟩ := i
    · contradiction
    exact Or.inr ⟨a,v,k⟩
  have k : X.hi=e (mark x)+1 := by
    have u := X.upper.bounds (mark x) (show rel R x none (mark x).val from Or.inl rfl)
    rcases X.upper.hit with w|⟨i,p,w⟩
    · have := g.bound (mark x);omega
    obtain ⟨_|a,t⟩ := i
    · contradiction
    change a=x ∨ R x a at p
    change e (mark a)+1=X.hi at w
    rcases p with rfl|p
    · exact w.symm
    · have q := g.respects (i:=mark x) (j:=mark a) p
      omega
  rw [wait,h.eq,count_val,k]
  change _ = e (mark x)-X.lo+1 ∧ _
  exact ⟨by omega,rfl⟩

theorem slots_count (g : Listing (induced (rel R x) none) N e)
    (X : Slots (rel R x) N e) (j : Int) (hj : 1 ≤ j) :
    tally (fiber X) (fun f => atom j (V none (some x) f)) =
      if j ≤ wait R ((names α).back e) x then 1 else 0 := by
  obtain ⟨c,t⟩ := size g X
  rw [evaluate X _ (fun i => atom j (↑(count X)-i)),reverse_sum (atom j),Int.sub_self,
      Int.zero_add]
  · unfold atom
    rw [delta_sum]
    split <;> split <;> omega
  · intro a ha
    change atom j (insert none e a (mark x).val-insert none e a none) = _
    rw [at_old,at_x,shift,flag,if_pos (by have := ha.2;omega),count_val]
    congr 1;omega

theorem exact_count {B : List (Option α → Int)} (ord : Strict R)
    (ls : Enumerates R N L) (x : α)
    (bs : Enumerates (rel R x) (N+1) B) (j : Int) (hj : 1 ≤ j) :
    (Law.ofPair B none (some x)).freq j = survival R L x j := by
  have d : Enumerates (induced (rel R x) none) N ((names α).lifts L) := by
    rw [old];exact (names α).all ls
  simp only [Law.ofPair,Law.freq,mapped]
  rw [assemble (strict ord x) bs d _
      (fun e => if j ≤ wait R ((names α).back e) x then 1 else 0)
      (fun e g X => slots_count g X j hj)]
  simp only [Rename.lifts,mapped,Rename.fst,survival]

theorem concavity (ks : KahnSaks) (ord : Strict R) (ls : Enumerates R N L)
    (ne : L ≠ []) (x : α) : Concave (survival R L x) := by
  have d : Enumerates (induced (rel R x) none) N ((names α).lifts L) := by
    rw [old];exact (names α).all ls
  obtain ⟨B,t,_⟩ := add_label (strict ord x) d (by simp [Rename.lifts,ne])
  have k := ks (strict ord x) t none (some x) (by simp)
  have e := exact_count ord ls x t
  constructor
  · intro i h
    rw [←e i h]
    exact Law.frequency _ _
  · intro i _ h
    apply Int.lt_of_lt_of_le h
    apply mono
    intro f _
    split <;> split <;> omega
  · intro i h
    rw [←e i h,←e (i+2) (by omega),←e (i+1) (by omega)]
    exact k i h

#print axioms Insertion.Rank.Clone.exact_count
#print axioms Insertion.Rank.Clone.concavity
end Clone
end Rank
end Insertion
