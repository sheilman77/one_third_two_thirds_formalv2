import NOTT.RaceCut
set_option backward.isDefEq.respectTransparency false
/- An all-discrete erasure estimate. It is enough to have a uniform
   next-step bound at cuts where the greatest predecessor has just
   appeared and the competing point is still absent. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev dual)
variable {t : α} {m : Nat}

open Rank.One (W M)
variable {g : Nat → α} {c d : Int}

theorem pay_chain {u v f m n z : Int} (l : 0<n) (e : 0≤d) (r : 0≤u)
    (a : 0≤z) (q : c*v≤d*f) (h : n*f≤u*m) (b : m*z≤n*n) :
    c*v*z≤d*u*n := by
  have i := Int.mul_le_mul_of_nonneg_left q (Int.le_of_lt l)
  have j := Int.mul_le_mul_of_nonneg_left h e
  rw [Int.mul_left_comm n d] at i
  have y := Int.mul_le_mul_of_nonneg_right (Int.le_trans i j) a
  have k := Int.mul_le_mul_of_nonneg_left b (Int.mul_nonneg e r)
  apply Int.le_of_mul_le_mul_left _ l
  rw [show n*(c*v)*z=n*(c*v*z) by ipoly,show d*(u*m)*z=d*u*(m*z) by ipoly] at y
  rw [show n*(d*u*n)=d*u*(n*n) by ipoly]
  exact Int.le_trans y k

theorem precede_nn (L : List (α → Int)) (a b : α) : 0≤precede L a b :=
  Finite.positive (fun _ _ => by split <;> omega)

theorem precede_rare {a b : α} (r : rare L b a) :
    10000*precede L a b≤3337*↑L.length := by
  have e : precede L a b=(Law.ofPair L b a).P := by
    rw [Law.P,Law.tail,Law.ofPair,mapped]
    apply equal
    intro f _
    unfold One.V;split <;> split <;> omega
  rw [e]
  exact r

variable (w : World R A K L)
include w

theorem immediate (p : Greatest R a x) : tally L (next a x)=M R L x := by
  apply equal
  intro f h
  have d := (w.lists.exactList _).mp h
  have e : Lower R id f x (f a+1) := by
    refine ⟨by have := d.bound a;omega,?_,Or.inr ⟨a,p.edge,rfl⟩⟩
    intro t v
    rcases p.all t v with rfl|q
    · omega
    have := d.respects q
    omega
  rw [next,Placement.early,Rank.wait,e.eq]
  split <;> split <;> omega

theorem greatest_wait (p : Greatest R a x) : W R L x=mean L x-mean L a := by
  rw [W,mean,mean,←minus]
  apply equal
  intro f h
  have d := (w.lists.exactList _).mp h
  have e : Lower R id f x (f a+1) := by
    refine ⟨by have := d.bound a;omega,?_,Or.inr ⟨a,p.edge,rfl⟩⟩
    intro t v
    rcases p.all t v with rfl|q
    · omega
    have := d.respects q
    omega
  rw [Rank.wait,e.eq];omega

theorem erasure (g0 : Ranked.Profile R K L g) (e : a≠b) (n : x≠b)
    (p : Greatest R a x) (l : 0≤d) (s : RateAt R A K L a b c d) :
    c*precede L x b*W R L x ≤ d*precede L a b*↑L.length := by
  have t := opposite w p.edge e
  rw [preceding,immediate w p] at t
  have v := g0.hyp.waits x
  exact pay_chain g0.hyp.size l (precede_nn _ _ _) (Int.le_trans
    (Int.le_of_lt g0.hyp.size) v.1) (cut_rate w e n p l s) t v.2.2.1

theorem erasure_short (g0 : Ranked.Profile R K L g) (e : a≠b) (n : x≠b)
    (p : Greatest R a x) (l : 0≤d) (s : RateAt R A K L a b c d) (r : rare L b a) :
    10000*(c*precede L x b*W R L x) ≤ d*3337*(↑L.length*↑L.length) := by
  have k := Int.mul_le_mul_of_nonneg_left (erasure w g0 e n p l s) (show (0:Int)≤10000 by decide)
  have z := Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul_of_nonneg_right
    (precede_rare r) (Int.le_of_lt g0.hyp.size)) l
  rw [show 10000*(d*precede L a b*↑L.length)=d*(10000*precede L a b*↑L.length) by ipoly] at k
  rw [show d*3337*((↑L.length:Int)*↑L.length)=d*(3337*↑L.length*↑L.length) by ipoly]
  exact Int.le_trans k z

#print axioms Insertion.Cuts.erasure_short
end
end Insertion.Cuts
