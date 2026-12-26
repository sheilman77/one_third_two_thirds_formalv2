import NOTT.Family

/- Exact unnormalized expectation on all linear extensions. Dividing
   every term by the same positive extension count yields the uniform
   expectation. No restriction on the number of insertion positions. -/
namespace Insertion.Rank
open Point Placement Finite
set_option autoImplicit false
set_option maxHeartbeats 4000000

structure Enumerates {α : Type} (R : α → α → Prop) (N : Int) (L : List (α → Int)) : Prop where
  unique : L.Nodup
  exactList : ∀ f, f ∈ L ↔ Listing R N f

variable {α : Type} {R : Point α → Point α → Prop} {N : Int} {L : List (Point α → Int)}

theorem average (ord : Strict R) (h : Enumerates R (N+2) L)
    {forced : Bool} (mode : forced=true ↔ R x y) (yx : ¬ R y x)
    (P : (Point α → Int) → Int)
    (cond : ∀ (e : α → Int) (X : Window R old N e x) (Y : Window R old N e y),
       0 ≤ tally (family X Y forced) P) :
    0 ≤ tally L P := by
  apply group h.unique erase P
  intro f hf
  have t := (decompose ((h.exactList f).mp hf)).1
  let X := window ord t x
  let Y := window ord t y
  refine ⟨family X Y forced, distinct X Y _,?_,cond _ X Y⟩
  intro g
  rw [member X Y ord t mode yx,h.exactList]

/-- (25) for incomparable points. The individual summand uses the true
    predecessor, successor, rank difference and the two earliest indicators.
    The price function already includes the subtraction of U. -/
theorem erasure (ord : Strict R) (h : Enumerates R (N+2) L) (xy : ¬ R x y) (yx : ¬ R y x)
    {r : Input} (hr : Valid r) {price : Int → Int} (k : r.value = both price) :
    0 ≤ tally L (earn R N r.fees price) :=
  average ord h (forced:=false) (by simp [xy]) yx _
    (fun _ X Y => incomparable X Y ord xy yx hr k)

theorem ordered_erasure (ord : Strict R) (h : Enumerates R (N+2) L) (xy : R x y)
    {r : Input} (hr : OrderedValid r) {price : Int → Int} (k : r.value = ordered price)
    (f : r.fees = onlyMass r.fees.my r.fees.mx) :
    0 ≤ tally L (earn R N r.fees price) :=
  average ord h (forced:=true) (by simp [xy]) (fun yx => ord.irrefl x (ord.trans xy yx)) _
    (fun _ X Y => comparable X Y ord xy hr k f)

#print axioms Insertion.Rank.erasure
#print axioms Insertion.Rank.ordered_erasure
end Insertion.Rank
