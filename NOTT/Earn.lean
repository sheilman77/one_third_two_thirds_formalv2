import NOTT.Pack
import NOTT.OrderedSlots

/- Evaluate the actual wait, mass indicator and loss on a full
   extension after reinsertion. There is no conditioning hypothesis. -/
namespace Insertion.Rank
open Point Placement
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

variable {α : Type} {R : Point α → Point α → Prop}
variable {N a b l h : Int} {e : α → Int} {o : Bool} {z : Point α}
variable {f : Point α → Int}

theorem old_low (L : Lower R old e z l) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (noneX : ¬ R x z) (noneY : ¬ R y z) (o : Bool) :
    Lower R id (pack e a b o) z (l+flag (a<l)+flag (b<l)) := by
  have g : l+flag (a<l)+flag (b<l) = put a b (l-1)+1 := by
    unfold put flag
    split <;> split <;> split <;> split <;> omega
  rw [g]
  constructor
  · have t := L.floor
    unfold put flag
    split <;> split <;> omega
  · intro t p
    cases t with
    | x => exact False.elim (noneX p)
    | y => exact False.elim (noneY p)
    | old i =>
      have j := L.bounds i p
      change put a b (e i) < _
      by_cases u : e i = l-1
      · rw [u]; omega
      have v := put_strict (by omega : e i < l-1) a b
      omega
  · rcases L.hit with k|⟨i,t,k⟩
    · left
      unfold put flag
      split <;> split <;> omega
    · exact Or.inr ⟨old i,t,by rw [pack,show e i=l-1 by omega]⟩

theorem old_high (H : Upper R old N e z h) (ha : a ≤ N) (hb : b ≤ N)
    (noneX : ¬ R z x) (noneY : ¬ R z y) (o : Bool) :
    Upper R id (N+2) (pack e a b o) z (h+flag (a<h)+flag (b<h)) := by
  have g : h+flag (a<h)+flag (b<h) = put a b (h-1)+1 := by
    unfold put flag
    split <;> split <;> split <;> split <;> omega
  rw [g]
  constructor
  · have t := H.ceiling
    unfold put flag
    split <;> split <;> omega
  · intro t p
    cases t with
    | x => exact False.elim (noneX p)
    | y => exact False.elim (noneY p)
    | old i =>
      have j := H.bounds i p
      change _ ≤ put a b (e i)+1
      by_cases u : e i = h-1
      · rw [u]; omega
      have v := put_strict (by omega : h-1 < e i) a b
      omega
  · rcases H.hit with k|⟨i,t,k⟩
    · left
      unfold put flag
      split <;> split <;> omega
    · exact Or.inr ⟨old i,t,by rw [pack,show e i=h-1 by omega]⟩

theorem cmp_low (ord : Strict R) (xy : R x y) (L : Lower R old e Point.y l)
    (ha : 0 ≤ a) (hb : l ≤ b) :
    Lower R id (pack e a b true) y (max a l+1) := by
  constructor
  · omega
  · intro t p
    cases t with
    | x => simp only [pack,rx,if_true]; omega
    | y => exact False.elim (ord.irrefl y p)
    | old i =>
      have t := L.bounds i p
      simp only [pack,put,flag]
      split <;> split <;> omega
  · right
    by_cases g : l ≤ a
    · exact ⟨x,xy,by simp only [pack,rx,if_true];omega⟩
    rcases L.hit with t|⟨i,u,t⟩
    · omega
    · refine ⟨old i,u,?_⟩
      simp only [pack,put,flag]
      split <;> split <;> omega

theorem wait_x (ord : Strict R) (yx : ¬R y x) (X : Window R old N e x)
    (wa : X.allows a) (hb : 0 ≤ b) (al : align a b o) :
    wait R (pack e a b o) x = delay (a-X.lo) (b-X.lo) o := by
  have d := old_low X.lower (X.range wa).1 hb (ord.irrefl _) yx o
  unfold wait
  rw [d.eq]
  have t := wa.1
  cases o <;> simp only [pack,rx,delay,if_true,Bool.false_eq_true,if_false,flag,align] at *
    <;> split <;> split <;> try omega
  all_goals split <;> omega

theorem wait_y (ord : Strict R) (xy : ¬R x y) (Y : Window R old N e y)
    (wb : Y.allows b) (ha : 0 ≤ a) (al : align a b o) :
    wait R (pack e a b o) y = delay (b-Y.lo) (a-Y.lo) (!o) := by
  have d := old_low Y.lower ha (Y.range wb).1 xy (ord.irrefl _) o
  unfold wait
  rw [d.eq]
  have t := wb.1
  cases o <;> simp only [pack,ry,delay,if_true,Bool.false_eq_true,if_false,flag,align,
      Bool.not_false,Bool.not_true] at *
    <;> split <;> split <;> try omega
  all_goals split <;> omega

theorem loss_x (ord : Strict R) (xy : ¬R x y) (X : Window R old N e x)
    (wa : X.allows a) (hb : b ≤ N) (al : align a b o) :
    pos (pack e a b o y - first R (N+2) (pack e a b o) x) = pos (b-X.hi+1) := by
  have d := old_high X.upper (X.range wa).2 hb (ord.irrefl _) xy o
  unfold first
  rw [d.eq]
  have t := wa.2
  cases o <;> simp only [pack,ry,if_true,Bool.false_eq_true,if_false,flag,align,pos] at *
    <;> split <;> split <;> omega

noncomputable def earn (R : Point α → Point α → Prop) (N : Int) (r : Fees)
    (price : Int → Int) (f : Point α → Int) :=
  price (f y-f x)+r.loss*pos (f y-first R (N+2) f x) -
    bill (px r) r.mx (wait R f x) - bill (py r) r.my (wait R f y)

def length (X : Window R old N e z) := (X.hi-X.lo).toNat
theorem length_eq (X : Window R old N e z) : (↑(length X):Int) = X.hi-X.lo := by
  have t := X.width
  unfold length
  omega

theorem positive (X : Window R old N e z) : 0 < length X := by
  have t := X.width
  have u := length_eq X
  omega

theorem earned (ord : Strict R) (xy : ¬R x y) (yx : ¬R y x)
    (X : Window R old N e x) (Y : Window R old N e y)
    (wa : X.allows a) (wb : Y.allows b) (al : align a b o) (r : Fees) (price : Int → Int) :
    earn R N r price (pack e a b o) =
    payment r price (length X) (Y.lo-X.lo) (a-X.lo) (b-X.lo) o := by
  unfold earn payment
  rw [wait_x ord yx X wa (Y.range wb).1 al,wait_y ord xy Y wb (X.range wa).1 al,
    loss_x ord xy X wa (Y.range wb).2 al, length_eq,
    show b-X.lo-(Y.lo-X.lo)=b-Y.lo by omega, show a-X.lo-(Y.lo-X.lo)=a-Y.lo by omega,
    show b-X.lo-(X.hi-X.lo)+1=b-X.hi+1 by omega,
    show pack e a b o y-pack e a b o x = dist (a-X.lo) (b-X.lo) o by
      cases o <;> simp [pack,dist,ry,rx] <;> omega]

#print axioms Insertion.Rank.earned

theorem cmp_earned (ord : Strict R) (xy : R x y)
    (X : Window R old N e x) (Y : Window R old N e y)
    (wa : X.allows a) (wb : Y.allows b) (al : a ≤ b) (r : Fees) (price : Int → Int)
    (e0 : r = onlyMass r.my r.mx) :
    earn R N r price (pack e a b true) =
    orderedPay r price (Y.lo-X.lo) (a-X.lo) (b-X.lo) := by
  have yx : ¬ R y x := fun v => ord.irrefl x (ord.trans xy v)
  have x1 : wait R (pack e a b true) x = a-X.lo+1 :=
    wait_x ord yx X wa (Y.range wb).1 (show align a b true from al)
  have y1 : wait R (pack e a b true) y = b-max a Y.lo+1 := by
    unfold wait
    rw [(cmp_low ord xy Y.lower (X.range wa).1 wb.1).eq]
    simp only [pack,ry,if_true]
    omega
  have p1 : r.loss = 0 := by rw [e0];rfl
  have p2 : ∀ t, px r t = 0 := by intro t; rw [e0]; simp [px,onlyMass]
  have p3 : ∀ t, py r t = 0 := by intro t; rw [e0]; simp [py,onlyMass]
  unfold earn orderedPay bill
  rw [x1,y1,p1,p2,p3,
    show pack e a b true y-pack e a b true x = b-X.lo-(a-X.lo)+1 by
      simp [pack,rx,ry];omega]
  unfold early
  split <;> split <;> split <;> split <;> simp only [Int.zero_mul,Int.mul_one,Int.mul_zero]
    <;> omega

#print axioms Insertion.Rank.cmp_earned
end Insertion.Rank
