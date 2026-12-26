import NOTT.ThreePoints
set_option backward.isDefEq.respectTransparency false
/- Exact counts. With the signed distance convention of Tails.lean,
   (Law.ofPair L y x).P counts the event x before y. -/
namespace Insertion.Thirds
open Rank Finite Ideals Classical Ordinal
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000
variable {α : Type} {R : α → α → Prop} {A : List α} {D : α → Prop}
variable {L : List (α → Int)} {a b c x y : α}

def Apart (R : α → α → Prop) (x y : α) := x≠y ∧ ¬R x y ∧ ¬R y x

def before (L : List (α → Int)) (x y : α) :=
  tally L (fun f => if f x<f y then 1 else 0)

theorem tail_eq (L : List (α → Int)) (x y : α) : (Law.ofPair L y x).P=before L x y := by
  simp only [Law.ofPair,Law.P,Law.tail,mapped,One.V,before]
  apply equal
  intro f _
  split <;> split <;> omega

theorem count_eq (L : List (α → Int)) (x y : α) :
    before L x y = ↑(L.filter (fun f => decide (f x<f y))).length := by
  induction L with
  | nil => rfl
  | cons f L ih =>
    unfold before at *
    rw [cons,List.filter_cons,ih]
    by_cases a : f x<f y <;> simp [a] <;> omega

def Exact (n u v : Int) :=
  (3*u=n ∧ 3*v=2*n) ∨ (3*u=2*n ∧ 3*v=n)

theorem Exact.mul {n u v : Int} (h : Exact n u v) (k : Int) :
    Exact (k*n) (k*u) (k*v) := by
  unfold Exact
  rw [Int.mul_left_comm 3 k u,Int.mul_left_comm 3 k v,Int.mul_left_comm 2 k n]
  rcases h with ⟨a,b⟩|⟨a,b⟩ <;> simp [a,b]

def AllExact (R : α → α → Prop) (L : List (α → Int)) :=
  ∀ x y, Apart R x y → Exact ↑L.length (before L x y) (before L y x)

theorem Triple.exactThree (h : Triple R a b c) : AllExact R (three a b) := by
  intro x y k
  have ab := h.ab
  have bc := h.bc
  have ac := h.ac
  have ba := Ne.symm ab
  have ca := Ne.symm ac
  have cb := Ne.symm bc
  rcases h.cover x with u|u|u <;> rcases h.cover y with v|v|v <;>
    rw [u,v] at k ⊢ <;>
    simp [Apart,h.rel,ab,bc,ac,ba,ca,cb] at k <;>
    simp [Exact,before,three,cons,nil,put,ab,bc,ac,ba,ca,cb] <;> decide

theorem block_exact (h : IsBlock R D) (w : Roster A)
    {P : List (Subtype D → Int)} (u : Enumerates (onPart R D) (↑(card A D)) P) :
    AllExact (onPart R D) P := by
  rcases h with ⟨i,t⟩|⟨i,j,k,a,b,c,C,r⟩
  · intro x y m
    exact False.elim (m.1 (Subtype.ext (((t _).mp x.property).trans ((t _).mp y.property).symm)))
  let i' : Subtype D := ⟨i,(C _).mpr (Or.inl rfl)⟩
  let j' : Subtype D := ⟨j,(C _).mpr (Or.inr (Or.inl rfl))⟩
  let k' : Subtype D := ⟨k,(C _).mpr (Or.inr (Or.inr rfl))⟩
  have T : Triple (onPart R D) i' j' k' := by
    refine ⟨fun e => a (congrArg Subtype.val e),fun e => b (congrArg Subtype.val e),
      fun e => c (congrArg Subtype.val e),?_,?_⟩
    · intro x
      exact ((C _).mp x.property).imp Subtype.ext (Or.imp Subtype.ext Subtype.ext)
    intro x y
    rw [onPart,r _ _ x.property y.property]
    constructor
    · exact fun ⟨p,q⟩ => ⟨Subtype.ext p,Subtype.ext q⟩
    exact fun ⟨p,q⟩ => ⟨congrArg Subtype.val p,congrArg Subtype.val q⟩
  obtain ⟨B,t,e⟩ := subset_roster w D
  rw [←e,T.size t] at u
  have m : ∀ f, f∈P ↔ f∈three i' j' := fun f =>
    (u.exactList f).trans (T.extensions.exactList f).symm
  intro x y n
  rw [sizes u.unique T.extensions.unique m,before,before,
    same_tally u.unique T.extensions.unique m,same_tally u.unique T.extensions.unique m]
  exact T.exactThree x y n

#print axioms Insertion.Thirds.block_exact
#print axioms Insertion.Thirds.count_eq
end
end Insertion.Thirds
