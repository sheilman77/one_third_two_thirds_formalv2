import NOTT.Expense

/- Reusable endpoint evaluator, including a checked recurrence for
   every power. Division is used to propose the next integer pair.
   The proof accepts only the exact cross-multiplied identities. -/
namespace Insertion.Grid
open Law
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000

abbrev Test := Chord × Bool
def yes (z : Chord) : Test := (z,true)

def evolve (g : Grid) (m k : Int) (c : Test) : Test :=
  let w := g.next m k c.1
  (w,c.2 && decide (g.Check m k c.1 w))

def iterate (g : Grid) (k : Int) : Nat → Test → Test
  | 0,z => z
  | n+1,z => g.evolve 1 k (g.iterate k n z)

def bonus (g : Grid) : List Int → Test → Test
  | [],_ => yes ⟨0,0⟩
  | c::B,z =>
    let rem := g.bonus B (g.evolve 1 1 z)
    ((Chord.mul c z.1).add rem.1, z.2 && rem.2 && decide (0 ≤ c))

def high (g : Grid) (d : Offer) : Test :=
  if d.tail = 0 then yes ⟨0,0⟩ else
    let y := g.iterate (-1) 48 (yes g.start)
    (Chord.mul d.tail y.1, y.2 && decide (0 ≤ d.tail))

def charges (g : Grid) (d : Offer) (loss : Int) : Test :=
  let z := g.bonus d.B (g.evolve 0 1 (yes g.flat))
  let t := g.high d
  ((((Chord.mul d.C g.flat).add (Chord.mul (d.eta+loss) g.start)).add t.1).add z.1,
    decide (1000*(g.den/1000)=g.den ∧ 0 ≤ d.C ∧ 0 ≤ d.eta+loss) && t.2 && z.2)

variable {a : Law} {g : Grid} {d : Offer} {loss : Int}

theorem evolve_ok {m k : Int} {c : Test} (h : (g.evolve m k c).2 = true) :
    c.2 = true ∧ g.Check m k c.1 (g.evolve m k c).1 := by
  simpa only [evolve,Bool.and_eq_true,decide_eq_true_eq] using h

theorem negative (h : g.Inside a) (n : Nat)
    (first : g.Bound a (a.neg 0) g.start)
    (ok : (g.iterate (-1) n (yes g.start)).2=true) :
    g.Bound a (a.neg (↑n)) (g.iterate (-1) n (yes g.start)).1 := by
  induction n with
  | zero => exact first
  | succ n ih =>
    rw [iterate] at ok ⊢
    obtain ⟨prev,ck⟩ := evolve_ok ok
    rw [Int.natCast_succ]
    exact dec h (Int.ofNat_nonneg _) (ih prev) ck

theorem high_ok (h : g.Inside a) (first : g.Bound a (a.neg 0) g.start)
    (ok : (g.high d).2=true) : g.Bound a (d.tail*a.neg 48) (g.high d).1 := by
  unfold high at *
  split at ok
  · rename_i e
    rw [if_pos e,e,Int.zero_mul]
    exact zero _ _
  · rename_i e
    rw [if_neg e]
    obtain ⟨q,p⟩ := Bool.and_eq_true_iff.mp ok
    exact scale (negative h 48 first q) (of_decide_eq_true p)

theorem charges_bonus (h : g.Inside a) (B : List Int)
    (c : Test) (j : Int) (hj : 1 ≤ j)
    (init : c.2=true → g.Bound a (a.freq j) c.1)
    (ok : (g.bonus B c).2=true) :
    g.Bound a (a.prem B j) (g.bonus B c).1 := by
  induction B generalizing c j with
  | nil => exact zero _ _
  | cons z B ih =>
    rw [bonus] at ok ⊢
    simp only [Bool.and_eq_true,decide_eq_true_eq] at ok
    obtain ⟨⟨u,v⟩,k⟩ := ok
    rw [prem]
    exact add (scale (init u) k)
      (ih _ (j+1) (by omega) (fun h1 => inc h hj (init u) (evolve_ok h1).2) v)

theorem charges_ok (h : g.Inside a) (ok : (g.charges d loss).2=true) :
    g.Bound a (a.expense d loss) (g.charges d loss).1 := by
  simp only [charges,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨dv,u,v⟩,p⟩,ck⟩ := ok
  have t := first h dv
  exact add (add (add (scale (reversal h) u) (scale t v)) (high_ok h t p))
    (charges_bonus h d.B (g.evolve 0 1 (yes g.flat)) 1 (Int.le_refl _)
      (fun q => one h (evolve_ok q).2) ck)

def reaches (g : Grid) (d : Offer) (loss : Int) (target : Chord) : Bool :=
  let z := g.charges d loss
  z.2 && decide (3337*z.1.x ≤ 10000*g.den*(d.U-target.x) ∧
               3337*z.1.y ≤ 10000*g.den*(d.U-target.y))

theorem weighted {u v l r x y : Int} (hu : 0 ≤ u) (hv : 0 ≤ v)
    (e : l ≤ x) (f : r ≤ y) : u*l+v*r ≤ u*x+v*y :=
  Int.add_le_add (Int.mul_le_mul_of_nonneg_left e hu) (Int.mul_le_mul_of_nonneg_left f hv)

theorem combine {T : Chord} {balance : Int} (h : g.Inside a)
    (ok : g.reaches d loss T = true)
    (pay : d.U*a.S ≤ balance + a.expense d loss) :
    a.S*T.val (g.u a) (g.v a) ≤ (g.u a+g.v a)*balance := by
  simp only [reaches,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨c,e,f⟩ := ok
  have b := charges_ok h c
  let z := (g.charges d loss).1
  have t := Int.mul_le_mul_of_nonneg_left (weighted h.left h.right e f)
    (show 0 ≤ a.S by unfold S;omega)
  change a.S*(g.u a*(3337*z.x)+g.v a*(3337*z.y)) ≤ _ at t
  rw [show a.S*(g.u a*(3337*z.x)+g.v a*(3337*z.y)) = g.cost a z by
      unfold cost Chord.val;ipoly,
      show a.S*(g.u a*(10000*g.den*(d.U-T.x))+g.v a*(10000*g.den*(d.U-T.y))) =
        g.norm a*(d.U*a.S)-10000*g.den*(a.S*T.val (g.u a) (g.v a)) by
          unfold norm Chord.val;ipoly] at t
  have q := Int.le_trans b t
  have r := Int.mul_le_mul_of_nonneg_left pay (Int.le_of_lt (norm_pos h))
  rw [Int.mul_add] at r
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos (show (0:Int)<10000 by decide) h.scale)
  rw [← Int.mul_assoc (10000*g.den) (g.u a+g.v a)]
  change _ ≤ g.norm a*balance
  omega

def panel (l r : Int) (n : Nat) : Grid := ⟨l,r,1000*(l*r)^n⟩

#print axioms Insertion.Grid.charges_ok
#print axioms Insertion.Grid.combine
end Insertion.Grid
