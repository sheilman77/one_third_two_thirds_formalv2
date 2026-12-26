import NOTT.CutMoments
set_option backward.isDefEq.respectTransparency false

/- Slide a point towards the beginning without changing the order of any
   of the other labels. The original offset from a fixed other label,
   measured on the erased list, is enough to undo the slide. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)

open Rank.One (Rest shift unshift remove)
variable {f g : α → Int} {t s j : Int}

def slide (a : α) (f : α → Int) (t : Int) := One.insert a (remove a f) t
def erased (a b : α) (f : α → Int) := unshift (f a) (f b)

theorem moved (a : α) (f : α → Int) (t : Int) : slide a f t a=t :=
  One.at_x _ _ _

theorem unmoved (n : b≠a) : slide a f t b=shift t (erased a b f) :=
  One.at_old (x:=a) (e:=remove a f) ⟨b,n⟩

theorem lower_full (l : Listing R (↑K) f) (a : α) :
    Lower R id f a (bottom R f a) := by
  obtain ⟨z,h⟩ := lower_exists (ι:=id) (R:=R) l a
  rw [h.eq];exact h

theorem can_slide (o : Strict R) (l : Listing R (↑K) f)
    (h : bottom R f a ≤ t) (v : t≤f a) : Listing R (↑K) (slide a f t) := by
  have l1 : Listing R (↑K-1+1) f := by rw [Int.sub_add_cancel];exact l
  let X := window (ι:=Subtype.val) (R:=R) o (One.remove_listing a l1) a
  have q := X.legal.mp (One.allowed_remove a l1 X)
  have u := lower_full l a
  have d : X.allows t := by
    apply X.legal.mpr
    refine ⟨by have := q.1;have := u.floor;omega,?_,?_⟩
    · intro i z
      have k := u.bounds i.val z
      change unshift (f a) (f i.val) < t
      unfold unshift flag;split <;> omega
    intro i b
    have := q.2.2 i b
    omega
  have r := One.insert_listing o (One.remove_listing a l1) X d
  rwa [Int.sub_add_cancel] at r

theorem slide_inj (l : Listing R (↑K) f) (r : Listing R (↑K) g)
    (ne : b≠a) (d : f a-erased a b f=g a-erased a b g)
    (e : slide a f t=slide a g s) : f=g ∧ t=s := by
  have h := congrArg (remove a) e
  simp only [slide,One.remove_insert] at h
  have u : erased a b f=erased a b g := congrFun h ⟨b,ne⟩
  have z : f a=g a := by omega
  have l1 : Listing R (↑K-1+1) f := by rw [Int.sub_add_cancel];exact l
  have r1 : Listing R (↑K-1+1) g := by rw [Int.sub_add_cancel];exact r
  constructor
  · funext i
    exact (One.insert_remove a l1 i).symm.trans (by rw [h,z,One.insert_remove a r1])
  have := congrFun e a
  rwa [moved,moved] at this

variable {β : Type} {B : List β}
def countIf (B : List β) (P : β → Prop) : Int :=
  tally B (fun u => if P u then 1 else 0)

theorem count_length (B : List β) (P : β → Prop) :
    countIf B P=↑(B.filter (fun b => decide (P b))).length := by
  induction B with
  | nil => rfl
  | cons b B ih =>
    unfold countIf at *
    by_cases h : P b <;> simp [Finite.cons,h,ih] <;> omega

theorem inject_count (d : B.Nodup) (P Q : β → Prop) (low high : β → Int)
    (funct : β → Int → β) (bounded : ∀ u ∈ B, P u → low u≤high u)
    (takes : ∀ u ∈ B, P u → ∀ t, low u≤t → t<high u → funct u t ∈ B ∧ Q (funct u t))
    (inj : ∀ u ∈ B, P u → ∀ v ∈ B, P v → ∀ a b, funct u a=funct v b → u=v ∧ a=b) :
    tally B (fun u => if P u then high u-low u else 0) ≤ countIf B Q := by
  let bits := fun u => if P u then (List.range (high u-low u).toNat).map
    (fun j => funct u (low u+↑j)) else []
  have test : ∀ u v, v ∈ bits u ↔ P u ∧ ∃ j : Nat, j < (high u-low u).toNat ∧
      funct u (low u+↑j)=v := by
    intro u v;by_cases t : P u <;> simp [bits,t]
  have once : (B.flatMap bits).Nodup := by
    apply distinct_flat d
    · intro u h
      by_cases p : P u
      · rw [show bits u = _ from if_pos p]
        apply List.pairwise_map.mpr
        apply List.Pairwise.imp _ List.nodup_range
        intro i j n e
        have := (inj u h p u h p _ _ e).2
        omega
      simp [bits,p]
    intro u h v l z t k
    obtain ⟨p,i,_,e⟩ := (test u z).mp t
    obtain ⟨q,j,_,b⟩ := (test v z).mp k
    exact (inj u h p v l q _ _ (e.trans b.symm)).1
  have sub : B.flatMap bits ⊆ B.filter (fun b => decide (Q b)) := by
    intro z h
    obtain ⟨u,hu,k⟩ := List.mem_flatMap.mp h
    obtain ⟨p,j,t,rfl⟩ := (test _ _).mp k
    have v := takes u hu p (low u+↑j) (by omega) (by omega)
    exact List.mem_filter.mpr ⟨v.1,decide_eq_true v.2⟩
  have eq : tally B (fun u => if P u then high u-low u else 0) =
      tally (B.flatMap bits) (fun _ => 1) := by
    rw [flat]
    apply equal
    intro i hi
    by_cases p : P i
    · have := bounded _ hi p
      simp only [bits,if_pos p,const,List.length_map,List.length_range,Int.mul_one];omega
    simp [bits,p,Finite.nil]
  rw [eq,const,Int.mul_one,count_length]
  let Y := B.filter (fun b => decide (Q b))
  have dy : Y.Nodup := List.Pairwise.filter _ d
  have a := Finite.slice (fun i => i ∈ B.flatMap bits) True (fun _ => 1) dy once
    (by intro i;exact ⟨fun r => ⟨sub r,propext (iff_of_true r trivial)⟩,
       fun r => Eq.mpr r.2 trivial⟩)
  have h : tally (B.flatMap bits) (fun _ => 1) ≤ tally Y (fun _ => 1) := by
    rw [←a]
    apply Finite.mono
    intro i _;split <;> simp
  rw [const,const,Int.mul_one,Int.mul_one] at h
  exact h

#print axioms Insertion.Cuts.can_slide
#print axioms Insertion.Cuts.inject_count
end
end Insertion.Cuts
