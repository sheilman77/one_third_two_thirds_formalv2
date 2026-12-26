import NOTT.DistanceCost

/- Distance test at width 28 after the second pass. -/
namespace Insertion.Tiny
open Grid Coverage Law Dist
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 30000
set_option Elab.async false

def demand (m : Nat) := 56*25000 + 10000*twice m

def test (z : Item) : Bool :=
  let g := grid z
  let s := g.iterate 1 z.j (yes g.start)
  let t := g.iterate 1 z.j (yes g.flat)
  let f := g.minusCost (2*(↑z.j+↑z.m)) (Chord.mul 2 (s.1.add (Chord.mul (↑z.m) t.1)))
  decide (1000*(g.den/1000)=g.den) && s.2 && t.2 &&
    decide (10000*g.den*demand z.m ≤ 280000*f.x ∧
            10000*g.den*demand z.m ≤ 280000*f.y)

def bands : List Item := [⟨1000,12089,0,19⟩,⟨12089,15375,7,14⟩,⟨15375,16148,9,12⟩,
    ⟨16148,16701,10,12⟩,⟨16701,17483,11,11⟩,⟨17483,18328,12,10⟩,
    ⟨18328,21077,14,9⟩,⟨21077,22000,23,0⟩]

theorem passed : chain grid 22000 1000 bands = true ∧ bands.all test = true := by decide +kernel

variable {a : Law} {M : Int} {z : Item}

theorem reach (h : (grid z).Inside a) (m : a.Caps M)
    (ok : test z=true) : a.S*demand z.m ≤ 280000*(2*a.D+twice z.m*M) := by
  simp only [test,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨dv,s⟩,f⟩,l,r⟩ := ok
  have c := Grid.add (short_bound h z.j dv s) (scale (cumulative h z.j f) (Int.ofNat_nonneg z.m))
  have d := subtract h (scale c (show (0:Int)≤2 by decide)) (price_dist m z.j z.m)
  rw [Int.mul_comm a.S]
  exact extract h (lower_mul d (show (0:Int)≤280000 by decide)) l r


theorem resolve (s : a.Setup) (l : a.Local) (m : a.Caps M)
    (u : 28*M ≤ a.S) : 25000*a.S ≤ 10000*a.D := by
  by_cases v : 1000*a.P ≤ 22000*a.b
  · obtain ⟨p,q,h⟩ := select s passed.1 (begin_at s) v
    have r := reach h m (List.all_eq_true.mp passed.2 p q)
    have w := Int.mul_le_mul_of_nonneg_left u (twice_nn p.m)
    rw [demand,Int.mul_add a.S,Int.mul_add 280000,Int.mul_left_comm a.S 56,
      Int.mul_left_comm a.S 10000,Int.mul_comm a.S (twice _),
      Int.mul_comm a.S 25000] at r
    rw [Int.mul_left_comm] at w
    omega
  have d := (Period.global s l).1
  have p := Int.mul_le_mul_of_nonneg_right
    (show 25000*a.b ≤ 4988*a.b+975*a.P by have := s.pos;omega)
    (show 0 ≤ a.S by unfold S;omega)
  have b := Int.le_trans p d
  rw [Int.mul_comm 25000,Int.mul_assoc a.b,Int.mul_comm 10000,Int.mul_assoc a.b 10000] at b
  exact Int.le_of_mul_le_mul_left b s.pos

#print axioms Insertion.Tiny.passed
#print axioms Insertion.Tiny.resolve
end Insertion.Tiny
