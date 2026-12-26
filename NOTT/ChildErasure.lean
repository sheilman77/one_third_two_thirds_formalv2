import NOTT.Erasure
import NOTT.ChildRows
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows
open Rank Rank.One Finite Ideals Classical Tree Certificate
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 12000000
variable {d : List Nat} {r n i j k z : Nat}

open Delay
open Ledger.Geometry
variable {D m b c t h F : Int} {u v : Nat}

open Opening

theorem erasure_algebra {W N X d l h b : Int}
    (p : 0<N) (e : 0≤X) (g : 0<d) (t : 0<l)
    (s : d*(X*W)≤h*(N*N)) (q : l*N≤1000000*W)
    (r : h*1000000000000≤d*l*b) :
    1000000*X≤b*N := by
  have u := Int.mul_le_mul_of_nonneg_left s (show (0:Int)≤1000000000000 by decide)
  have v := Int.mul_le_mul_of_nonneg_right r (Int.mul_nonneg (Int.le_of_lt p) (Int.le_of_lt p))
  have w := Int.mul_le_mul_of_nonneg_left q (show 0≤1000000*(d*X) by
    have := Int.mul_nonneg (Int.le_of_lt g) e;omega)
  apply Int.le_of_mul_le_mul_left _ (Int.mul_pos (Int.mul_pos g t) p)
  rw [show d*l*N*(1000000*X)=1000000*(d*X)*(l*N) by ipoly,
    show d*l*N*(b*N)=d*l*b*(N*N) by ipoly]
  rw [show 1000000*(d*X)*(1000000*W)=1000000000000*(d*(X*W)) by ipoly] at w
  rw [show 1000000000000*(h*(N*N))=h*1000000000000*(N*N) by ipoly] at u
  exact Int.le_trans w (Int.le_trans u v)

namespace Scene
variable (s : Scene d r)

theorem child_erasure (p : ExactlyTwo d r) (u : Sole s.R (s.g 0) (s.g j))
    (l : 2≤i) (t : i<s.K) (f : Sole s.R (s.g 1) (s.g i))
    (q : h*s.N<1000000*s.H i) (z : 3360000<h)
    (v : 3337*1000000000000≤6663*(h-3360000)*b) : 1000000*s.missed i j≤b*s.N := by
  have m := s.plenty
  have g : Cuts.Greatest s.R (s.g 1) (s.g i) :=
    ⟨(f _).mpr rfl,fun x a => Or.inl ((f _).mp a)⟩
  have x := s.distinct (by omega : 0<i) t
  have y := s.distinct (by decide : 0<1) (by omega)
  have a : Cuts.RateAt s.R s.A s.K s.L (s.g 1) (s.g 0) 6663 10000 := by
    intro U k
    have h := (s.two_min p).1
    refine ⟨avail h (k.has (Ne.symm y)),?_⟩
    apply increasing_floor s.world everything k.residual (fun _ _ => trivial) (k.has (Ne.symm y))
      (avail h trivial) (by decide)
    rw [show remaining s.R s.A s.K s.L full=s.N from s.world.initial]
    exact (s.first_pair p).2.2
  have c := Cuts.erasure_short s.world s.prof (Ne.symm y) (Ne.symm x) g
    (by decide : (0:Int)≤10000) a (s.rare (by decide) (by omega))
  change 10000*(6663*Cuts.precede s.L (s.g i) (s.g 0)*s.wait i)≤10000*3337*(s.N*s.N) at c
  rw [s.first_unfinished u x]
  apply erasure_algebra (W:=s.wait i) (d:=6663) (h:=3337) (l:=h-3360000)
    s.positive (Cuts.precede_nn _ _ _) (by decide) (by omega) _ _ v
  · rw [←Int.mul_assoc]
    rw [Int.mul_assoc 10000 3337] at c
    exact Int.le_of_mul_le_mul_left c (by decide)
  rw [Int.sub_mul]
  have r := s.second_ub
  have i := s.earliest_last f
  unfold last at i
  omega

#print axioms Insertion.Rows.Scene.child_erasure
end Scene
end
end Insertion.Rows
