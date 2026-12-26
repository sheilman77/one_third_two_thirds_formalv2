import NOTT.UniversalSlope

/- The capped integer distance from Appendix A. Repeatedly subtract
   one endpoint mass from the next positive tail. -/
namespace Insertion

namespace Law
set_option autoImplicit false
set_option maxHeartbeats 6000000

def Caps (a : Law) (M : Int) : Prop := ∀ j : Int, a.freq j ≤ M

variable {a : Law} {M : Int}

theorem cap_at {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)}
    {x y : α} (ord : Rank.Strict R) (ls : Rank.Enumerates R (N+1) L)
    (ne : x ≠ y) : (ofPair L x y).Caps (min (Rank.One.M R L x) (Rank.One.M R L y)) := by
  intro j
  simp only [freq,ofPair,Finite.mapped]
  exact Rank.One.atom_limit ord ls ne j

theorem room (h : a.Caps M) (j : Int) (m : Nat) :
    a.cdf (j+↑m) ≤ a.cdf j + ↑m*M := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Int.natCast_succ,←Int.add_assoc,cdf_step,Int.add_mul,Int.one_mul]
    have := h (j+↑m+1)
    omega

theorem multi_short (h : a.Caps M) (j : Int) (m : Nat) :
    2*a.short (j+↑m) ≤ 2*(a.short j+↑m*a.cdf j)+↑m*(↑m-1)*M := by
  induction m with
  | zero => simp
  | succ m ih =>
    have v := room h j m
    rw [Int.natCast_succ,←Int.add_assoc j,short_step,
      show 2*(a.short j+(↑m+1)*a.cdf j)+(↑m+1)*(↑m+1-1)*M =
        2*(a.short j+↑m*a.cdf j)+↑m*(↑m-1)*M + 2*(a.cdf j+↑m*M) by ipoly]
    omega

theorem price_dist (h : a.Caps M) (j m : Nat) :
    2*(↑j+↑m)*a.S ≤ (2*a.D+↑m*(↑m-1)*M) + 2*(a.short ↑j+↑m*a.cdf ↑j) := by
  have t := multi_short h (↑j) m
  have v := a.price_lower (↑j+↑m)
  rw [Int.mul_assoc]
  omega

end Law

namespace Dist
open Grid Coverage Law Period
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 22000

structure Goal where
  last : Int
  fixed : Nat
  value : Int
  width : Bool

structure Item where
  l : Int
  r : Int
  j : Nat
  m : Nat

def grid (z : Item) := panel z.l z.r z.j

def twice (m : Nat) : Int := ↑m*(↑m-1)

def demand (q : Goal) (m : Nat) :=
  60*q.value + if q.width then 10000*twice m else 0

def test (q : Goal) (z : Item) : Bool :=
  let g := grid z
  let s := g.iterate 1 z.j (yes g.start)
  let t := g.iterate 1 z.j (yes g.flat)
  let f := g.minusCost (2*(↑z.j+↑z.m)) (Chord.mul 2 (s.1.add (Chord.mul (↑z.m) t.1)))
  decide (1000*(g.den/1000)=g.den ∧ (q.width=true ∨ z.m=q.fixed)) && s.2 && t.2 &&
    decide (10000*g.den*demand q z.m ≤ 300000*f.x ∧
            10000*g.den*demand q z.m ≤ 300000*f.y)

def check (q : Goal) (L : List Item) :=
  decide (1000*q.value ≤ 4988000+975*q.last) &&
    chain grid q.last 1000 L && L.all (test q)

def Meets (a : Law) (M : Int) (q : Goal) :=
  if q.width then 30*M ≤ a.S → q.value*a.S ≤ 10000*a.D
  else q.value*a.S ≤ 10000*a.D+5000*twice q.fixed*M

variable {a : Law} {M : Int} {q : Goal} {z : Item}

theorem reach (h : (grid z).Inside a) (m : a.Caps M)
    (ok : test q z=true) : a.S*demand q z.m ≤ 300000*(2*a.D+twice z.m*M) := by
  simp only [test,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨⟨dv,_⟩,s⟩,f⟩,l,r⟩ := ok
  have c := Grid.add (short_bound h z.j dv s) (scale (cumulative h z.j f) (Int.ofNat_nonneg z.m))
  have d := subtract h (scale c (show (0:Int)≤2 by decide)) (price_dist m z.j z.m)
  rw [Int.mul_comm a.S]
  exact extract h (lower_mul d (show (0:Int)≤300000 by decide)) l r

theorem twice_nn (m : Nat) : 0 ≤ twice m := by
  by_cases z : m=0
  · simp [twice,z]
  · exact Int.mul_nonneg (Int.ofNat_nonneg m) (by omega)

theorem apply_row (h : (grid z).Inside a) (m : a.Caps M)
    (ok : test q z=true) : Meets a M q := by
  have r := reach h m ok
  unfold Meets
  split
  · rename_i w
    intro u
    have v := Int.mul_le_mul_of_nonneg_left u (twice_nn z.m)
    rw [demand,if_pos w,Int.mul_add a.S,Int.mul_add 300000,Int.mul_left_comm a.S 60,
      Int.mul_left_comm a.S 10000,Int.mul_comm a.S (twice _),
      Int.mul_comm a.S q.value] at r
    rw [Int.mul_left_comm] at v
    omega
  · rename_i w
    simp only [test,Bool.and_eq_true,decide_eq_true_eq] at ok
    have b := ok.1.1.1.2.resolve_left w
    rw [demand,if_neg w,Int.add_zero,Int.mul_left_comm a.S 60,
      Int.mul_comm a.S q.value,b] at r
    rw [Int.mul_assoc 5000]
    omega

theorem resolve {L : List Item} (s : a.Setup) (l : a.Local) (m : a.Caps M)
    (ok : check q L=true) : Meets a M q := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨e,c⟩,f⟩ := ok
  by_cases v : 1000*a.P ≤ q.last*a.b
  · obtain ⟨p,u,h⟩ := select s c (begin_at s) v
    exact apply_row h m (List.all_eq_true.mp f p u)
  have d := (Period.global s l).1
  have r := Int.mul_le_mul_of_nonneg_right e (Int.le_of_lt s.pos)
  rw [Int.add_mul,Int.mul_assoc 1000,Int.mul_assoc 975] at r
  have p := Int.mul_le_mul_of_nonneg_right
    (show q.value*a.b ≤ 4988*a.b+975*a.P by omega)
    (show 0 ≤ a.S by unfold S;omega)
  have b := Int.le_trans p d
  rw [Int.mul_comm q.value,Int.mul_assoc a.b,Int.mul_comm 10000,Int.mul_assoc a.b 10000] at b
  have y := Int.le_of_mul_le_mul_left b s.pos
  unfold Meets
  split
  · exact fun _ => y
  · have m0 : 0 ≤ M := Int.le_trans (frequency a 0) (m 0)
    have t := Int.mul_nonneg (twice_nn q.fixed) m0
    rw [Int.mul_assoc 5000]
    omega

#print axioms Insertion.Dist.resolve
end Dist
end Insertion
