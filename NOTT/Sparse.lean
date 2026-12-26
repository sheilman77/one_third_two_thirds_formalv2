import NOTT.Features

/- Convert sparse row formulas to the coordinate representation used
   by the rounding theorem. Repeated features are added exactly. -/
namespace Insertion.Score
open Rank Rank.One Ranked Trace Certificate Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
variable {α : Type} {R : α → α → Prop} {D : α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {i j k n : Nat}

abbrev Terms (α : Type) := List (Feature α × Int)
structure Form (α : Type) where
  term : Int
  items : Terms α
  error : Int

def total (R : α → α → Prop) (D : α → Prop) (L : List (α → Int)) (i : Feature α) :=
  tally L (fun f => Feature.value R D f i)

def cost (x : Feature α → Int) (t : Terms α) := tally t (fun p => p.2*x p.1)

def coeff (t : Terms α) (i : Feature α) :=
  tally t (fun p => if i=p.1 then p.2 else 0)

def Form.row (r : Form α) (m : Int) : Row (Feature α) :=
  ⟨m*r.term,fun i => m*coeff r.items i⟩

def Form.bound (r : Form α) (R : α → α → Prop) (D : α → Prop) (L : List (α → Int)) :=
  r.term*↑L.length+cost (total R D L) r.items ≤ r.error*↑L.length

theorem dense {I : List (Feature α)} {t : Terms α} (v : I.Nodup)
    (h : ∀ p ∈ t, p.1 ∈ I) (x : Feature α → Int) :
    tally I (fun i => coeff t i*x i)=cost x t := by
  induction t with
  | nil => simp only [coeff,cost,Finite.nil,Int.zero_mul,zero]
  | cons p t ih =>
    have e : ∀ i, coeff (p::t) i=(if i=p.1 then p.2 else 0)+coeff t i :=
      fun _ => rfl
    have q : (fun i => (if i=p.1 then p.2 else 0)*x i) =
        (fun i => if i=p.1 then p.2*x p.1 else 0) := by
      funext i
      by_cases a : i=p.1
      · subst i;simp
      simp [a]
    simp only [e,Int.add_mul,plus,q,pick v,if_pos (h p (by simp))]
    rw [ih (fun j b => h j (by simp [b]))]
    rfl

theorem Form.valid {r : Form α} {I : List (Feature α)} (b : r.bound R D L)
    (d : I.Nodup) (h : ∀ p ∈ r.items, p.1 ∈ I) {m : Int} (u : 0 ≤ m) :
    tally L (fun f => (r.row m).atPoint I (Feature.value R D f)) ≤
      ↑L.length*(m*r.error) := by
  have a : ∀ f, (r.row m).atPoint I (Feature.value R D f)=
      m*r.term+m*tally I (fun i => coeff r.items i*Feature.value R D f i) := by
    intro f;rw [Row.atPoint,←scale];simp only [row,Int.mul_assoc]
  simp only [a]
  rw [plus L (fun _ => m*r.term) (fun f => m*tally I
    (fun i => coeff r.items i*Feature.value R D f i)),const,scale,
    swap L I (fun f i => coeff r.items i*Feature.value R D f i)]
  simp only [scale]
  change (↑L.length:Int)*(m*r.term)+m*tally I (fun i => coeff r.items i*total R D L i) ≤ _
  rw [dense d h (total R D L)]
  unfold bound at b
  rw [show (↑L.length:Int)*(m*r.term)+m*cost (total R D L) r.items =
    m*(r.term*↑L.length+cost (total R D L) r.items) by ipoly,
    show (↑L.length:Int)*(m*r.error)=m*(r.error*↑L.length) by ipoly]
  exact Int.mul_le_mul_of_nonneg_left b u

theorem rank_eq (R : α → α → Prop) (D : α → Prop) (L : List (α → Int)) (x : α) :
    total R D L (.rank x)=mean L x+↑L.length := by
  simp only [total,Feature.value,mean]
  rw [plus L (fun f => f x) (fun _ => 1),const,Int.mul_one]

theorem last_eq (R : α → α → Prop) (D : α → Prop) (L : List (α → Int)) (x : α) :
    total R D L (.last x)=mean L x+↑L.length-W R L x := by
  simp only [total,Feature.value,mean,W,Rank.wait]
  rw [plus L (fun f => f x-bottom R f x) (fun _ => 1),minus,const,Int.mul_one];omega

theorem earlier_eq (R : α → α → Prop) (D : α → Prop) (L : List (α → Int)) (x y : α) :
    total R D L (.earlier y x)=(Law.ofPair L x y).P := by
  simp only [total,Feature.value,Law.P,Law.tail,Law.ofPair,mapped]
  apply equal;intro f _;rw [V];split <;> split <;> omega

#print axioms Insertion.Score.Form.valid
end
end Insertion.Score
