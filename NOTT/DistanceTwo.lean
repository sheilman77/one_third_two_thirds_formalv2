import NOTT.Tails

/- The only rectangle where distance 2 occurs more often than 1
   and 3 together is a pair of singleton intervals one slot apart.
   Such a pair forces a common separator, hence comparability. -/
namespace Insertion.Rank.Two
open Point Placement One Finite
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 16000

def band (z : Int) := atom 0 z+atom 2 z-atom 1 z
def price (v : Int) := atom 1 v+atom 3 v-atom 2 v

theorem nonnegative (s : Int) {n : Nat} (h : 2 ≤ n) :
    0 ≤ sum (fun j => band (s+j)) n := by
  unfold band atom
  rw [sum_sub (fun j => (if s+j=0 then 1 else 0)+(if s+j=2 then 1 else 0))
      (fun j => if s+j=1 then 1 else 0),
      sum_add (fun j => if s+j=0 then 1 else 0) (fun j => if s+j=2 then 1 else 0),
      delta_sum,delta_sum,delta_sum]
  split <;> split <;> split <;> omega

theorem all_sum {g : Int → Int} (h : ∀ i, 0 ≤ g i) (n : Nat) : 0 ≤ sum g n := by
  induction n with
  | zero => exact Int.le_refl _
  | succ n ih => exact Int.add_nonneg ih (h ↑n)

theorem box {m n : Nat} {s : Int} (u : 0 < m) (v : 0 < n)
    (e : m=1 → n=1 → s≠1) : 0 ≤ cells m n s (fun i j => band (j-i)) := by
  unfold cells
  by_cases q : 2 ≤ n
  · apply all_sum
    intro i
    simp only [show ∀ j : Int, s+j-i=s-i+j by intro;omega]
    exact nonnegative _ q
  by_cases p : 2 ≤ m
  · rw [swap_sum (fun i j => band (s+j-i))]
    apply all_sum
    intro j
    rw [reverse_sum band]
    exact nonnegative _ p
  have a : m=1 := by omega
  have b : n=1 := by omega
  have z := e a b
  subst m;subst n
  simp [sum,band,atom,z]
  split <;> split <;> omega

variable {α : Type} {R : Point α → Point α → Prop} {N : Int} {e : α → Int}
variable {L : List (Point α → Int)}

theorem tied (ord : Strict R) (g : Listing (restrict R old) N e)
    (X : Window R old N e x) (Y : Window R old N e y)
    (u : length X=1) (v : length Y=1) (s : Y.lo-X.lo=1) : R x y := by
  have f := length_eq X
  have h := length_eq Y
  have a := X.lower.floor
  have b := Y.upper.ceiling
  rcases X.upper.hit with k|⟨i,t,k⟩
  · omega
  rcases Y.lower.hit with l|⟨j,z,l⟩
  · omega
  have r : i=j := g.unique (by omega)
  subst j
  exact ord.trans t z

theorem local_sum (ord : Strict R) (xy : ¬R x y)
    (g : Listing (restrict R old) N e) (X : Window R old N e x) (Y : Window R old N e y) :
    0 ≤ tally (family X Y false) (fun f => price (V x y f)) := by
  rw [over_family X Y false _ (fun i j => band (j-i))]
  · exact box (Rank.positive X) (Rank.positive Y) (fun u v s => xy (tied ord g X Y u v s))
  intro a b _ _
  have c : price (V x y (pack e a b true)) = band (b-X.lo-(a-X.lo)) := by
    simp only [price,V,pack,ry,rx,if_true,band,atom]
    rw [show b-X.lo-(a-X.lo)=b-a by omega,
      show b+1-a=b-a+1 by omega]
    simp only [show b-a+1=1 ↔ b-a=0 by omega,show b-a+1=3 ↔ b-a=2 by omega,
      show b-a+1=2 ↔ b-a=1 by omega]
  have d : b ≤ a → price (V x y (pack e a b false))=0 := by
    intro w
    simp only [price,V,pack,ry,rx,Bool.false_eq_true,if_false,atom]
    split <;> split <;> split <;> omega
  simp only [two,true_and,append]
  split
  · split
    · rename_i p;rw [cons,nil,cons,nil,c,d p];omega
    · rw [cons,nil,c];omega
  · rename_i p
    rw [if_pos (show b ≤ a by omega),cons,nil,d (by omega)]
    unfold band atom
    split <;> split <;> split <;> omega

theorem bound (ord : Strict R) (ls : Enumerates R (N+2) L)
    (xy : ¬R x y) (yx : ¬R y x) :
    (Law.ofPair L x y).freq 2 ≤ (Law.ofPair L x y).b+(Law.ofPair L x y).freq 3 := by
  have q : 0 ≤ tally L (fun f => price (V x y f)) := by
    apply group ls.unique erase
    intro f hf
    have g := (decompose ((ls.exactList f).mp hf)).1
    let X := window ord g x
    let Y := window ord g y
    refine ⟨family X Y false,distinct X Y _,?_,local_sum ord xy g X Y⟩
    intro w
    rw [member X Y ord g (by simp [xy]) yx,ls.exactList]
  simp only [Law.b,Law.freq,Law.ofPair,mapped]
  simp only [price,minus,plus] at q
  omega

#print axioms Insertion.Rank.Two.bound
end Insertion.Rank.Two
