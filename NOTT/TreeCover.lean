import NOTT.SingleChild
set_option backward.isDefEq.respectTransparency false
/- The stopping rule is arbitrary. For any choice of internal nodes the
   finite set of leaves suffices. The parameter 40 is convenient for
   subsequent estimates, and is removed by Ordinal.reduction. -/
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

def leaves (expand : Node → Bool) : Nat → Node → List Node
  | 0, k => [k]
  | t+1, k => if expand k then
        (children k.1 k.2).flatMap (leaves expand t)
      else [k]

def terminals (expand : Node → Bool) := leaves expand 10 ([0],0)

variable {c : Nat → Nat}

theorem covered (e : Node → Bool) (s : Coherent c K) (q : NoTwo c K)
    (t : Nat) (b : n+t≤K) (v : Valid c K n r) :
    ∃ m a, n≤m ∧ m≤n+t ∧ (word c m,a) ∈ leaves e t (word c n,r) ∧ Valid c K m a := by
  induction t generalizing n r with
  | zero => exact ⟨n,r,by omega,by omega,by simp [leaves],v⟩
  | succ t ih =>
    rw [leaves]
    split
    · obtain ⟨u,h,g⟩ := successor s q (by omega) v
      obtain ⟨m,a,j,k,d,x⟩ := ih (by omega) g
      exact ⟨m,a,by omega,by omega,List.mem_flatMap.mpr ⟨_,h,d⟩,x⟩
    exact ⟨n,r,by omega,by omega,by simp,v⟩

theorem reaches (e : Node → Bool) (w : World R A K L) (p : Profile R K L g)
    (d : Reduced R) (l : 11≤K) :
    ∃ m a, 1≤m ∧ m≤11 ∧ (word (digit R g) m,a) ∈ terminals e ∧
      Valid (digit R g) K m a :=
  covered e (coherent w.strict g K) (no_two p w) 10 l (more_minima p d)

/-- These are mathematical statements indexed by a finite tree. In this
    form each statement still quantifies over all exterior orders. -/
def Impossible (k : Node) : Prop :=
  ∀ {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)} {g : Nat → α},
    Roster A → Profile R A.length L g → Reduced R → 40≤A.length →
    k.1.length ≤ 11 → word (digit R g) k.1.length=k.1 →
    Valid (digit R g) A.length k.1.length k.2 → False

theorem global (ks : KahnSaks) (e : Node → Bool) (all : ∀ k ∈ terminals e, Impossible k)
    (o : Strict R) (w : Roster A) (l : Enumerates R (↑A.length) L)
    (ne : L≠[]) (nott : ¬Tight R) : Balanced L := by
  apply reduction (n:=40) _ o w l ne nott
  intro β S B E a b f v bias d k
  obtain ⟨g,p⟩ := Ranked.sorted b rfl (Cumulative.inputs ks a f v bias) (by omega)
  obtain ⟨m,r,_,t,h,y⟩ := reaches e (A:=B) ⟨a,b,rfl,f⟩ p d (by omega)
  apply all _ h b p d k
  · simpa using t
  · simp
  · simpa using y

#check Insertion.Tree.global
#print axioms Insertion.Tree.reaches
#print axioms Insertion.Tree.global
end
end Insertion.Tree
