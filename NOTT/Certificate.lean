import NOTT.FiniteMean

/- Section 3, the integer certificate criterion. Coefficients are
   numerators in common units. A unit of slack can be made exactly
   10^(-9) by choosing the denominator appropriately. -/
namespace Insertion.Certificate
open Finite
set_option autoImplicit false
set_option maxHeartbeats 5000000
variable {α ι ρ β : Type}

structure Row (ι : Type) where
  term : Int
  coeff : ι → Int

def Row.atPoint (r : Row ι) (I : List ι) (x : ι → Int) :=
  r.term + tally I (fun i => r.coeff i*x i)

def combine (rs : List ρ) (w : ρ → Int) (rows : ρ → Row ι)
    (allow : ρ → Int) (slack : Int) : Row ι :=
  ⟨tally rs (fun r => w r*((rows r).term-allow r-slack)),
   fun i => tally rs (fun r => w r*(rows r).coeff i)⟩

def floorRow (d : Int) (r : Row ι) : Row ι :=
  ⟨r.term/d,fun i => r.coeff i/d⟩

theorem lower {d : Int} (hd : 0 < d) (r : Row ι) (I : List ι) {x : ι → Int}
    (nonneg : ∀ i ∈ I, 0 ≤ x i) :
    d*(floorRow d r).atPoint I x ≤ r.atPoint I x := by
  have a : ∀ u : Int, d*(u/d) ≤ u := by
    intro u;rw [Int.mul_comm];exact Int.ediv_mul_le _ (by omega)
  unfold Row.atPoint floorRow
  rw [Int.mul_add,←scale]
  apply Int.add_le_add (a _)
  apply mono
  intro i hi
  rw [←Int.mul_assoc]
  exact Int.mul_le_mul_of_nonneg_right (a _) (nonneg _ hi)

theorem linear (rs : List ρ) (w : ρ → Int) (rows : ρ → Row ι)
    (allow : ρ → Int) (slack : Int) (I : List ι) (x : ι → Int) :
    (combine rs w rows allow slack).atPoint I x =
    tally rs (fun r => w r*((rows r).atPoint I x-allow r-slack)) := by
  induction rs with
  | nil =>
    simp only [Row.atPoint,combine,Finite.nil,Int.zero_mul,Finite.zero,Int.add_zero]
  | cons r rs ih =>
    rw [cons,←ih]
    simp only [Row.atPoint,combine,cons,Int.add_mul,Int.mul_assoc]
    rw [plus,scale]
    ipoly

theorem negative {rs : List ρ} {f : ρ → Int} (n : ∀ r ∈ rs, f r ≤ 0)
    (h : ∃ r ∈ rs, f r < 0) : tally rs f < 0 := by
  induction rs with
  | nil => simp at h
  | cons a rs ih =>
    have b := n a (by simp)
    have c : ∀ r ∈ rs, f r ≤ 0 := fun r hr => n r (by simp [hr])
    rw [cons]
    obtain ⟨r,hr,t⟩ := h
    rcases List.mem_cons.mp hr with e|p
    · subst r
      have z := mono (f:=f) (g:=fun _ => 0) c
      rw [zero] at z;omega
    · have := ih c ⟨r,p,t⟩;omega

def fibers (L : List α) (proj : α → β) (score : α → Int) :=
  ∀ a ∈ L, ∃ ys : List α, ys.Nodup ∧ (∀ t, t ∈ ys ↔ t ∈ L ∧ proj t=proj a) ∧
    0 ≤ tally ys score

/-- A common denominator is cleared before aggregation and flooring.
    An error bound is needed only for rows of positive weight. -/
theorem criterion {L : List α} (distinct : L.Nodup) (ne : L ≠ [])
    (I : List ι) (X : α → ι → Int) (nn : ∀ x ∈ L, ∀ i ∈ I, 0 ≤ X x i)
    (rs : List ρ) (w : ρ → Int) (rows : ρ → Row ι) (allow : ρ → Int)
    {d slack : Int} (hd : 0 < d) (hs : 0 < slack)
    (nw : ∀ r ∈ rs, 0 ≤ w r) (nz : ∃ r ∈ rs, 0 < w r)
    (bounds : ∀ r ∈ rs, 0 < w r →
      tally L (fun x => (rows r).atPoint I (X x)) ≤ ↑L.length*allow r)
    (proj : α → β)
    (safe : fibers L proj (fun x =>
      (floorRow d (combine rs w rows allow slack)).atPoint I (X x))) : False := by
  let B := combine rs w rows allow slack
  have p := group distinct proj _ safe
  have q := Int.mul_nonneg (Int.le_of_lt hd) p
  rw [←scale] at q
  have u := Int.le_trans q (mono (fun a ha => lower hd B I (nn a ha)))
  simp only [B,linear] at u
  rw [swap L rs (fun x r => w r*((rows r).atPoint I (X x)-allow r-slack))] at u
  have m : 0 < (L.length:Int) := by
    have : L.length ≠ 0 := fun z => ne (List.length_eq_zero_iff.mp z)
    omega
  let Y := fun r => tally L (fun x => w r*((rows r).atPoint I (X x)-allow r-slack))
  have y : ∀ r ∈ rs, 0 < w r → Y r < 0 := by
    intro r hr wr
    unfold Y
    rw [scale,minus,minus,const,const]
    exact Int.mul_neg_of_pos_of_neg wr
      (by have := bounds r hr wr;have := Int.mul_pos m hs;omega)
  have v : ∀ r ∈ rs, Y r ≤ 0 := by
    intro r hr
    by_cases a : 0 < w r
    · exact Int.le_of_lt (y _ hr a)
    have e : w r=0 := by have := nw _ hr;omega
    simp only [Y,e,Int.zero_mul,zero,Int.le_refl]
  obtain ⟨r,hr,t⟩ := nz
  have a := negative v ⟨r,hr,y r hr t⟩
  change 0 ≤ tally rs Y at u
  omega

#print axioms Insertion.Certificate.criterion
end Insertion.Certificate
