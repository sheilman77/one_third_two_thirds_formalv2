import NOTT.ComparisonBounds
set_option backward.isDefEq.respectTransparency false

/- Appendix F in count units. N is the total number of extensions.
   p counts y before x, a counts adjacent x then y, B counts unfinished
   predecessors. The correction 2akp-k(k+1)a^2 is kept exact. -/
namespace Insertion.Cuts
open Rank Finite Ideals Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 30000
variable {α : Type} {R : α → α → Prop} {A : List α} {U V H J : α → Prop}
variable {x y a b : α} {K : Nat} {L : List (α → Int)}

open Ranked (rev)
variable {D : α → Prop} {E F G T : Weight α}

open Ranked (dual)

open Rank.One (Rest shift unshift remove)
variable {f g : α → Int} {t s j : Int}


structure Compare (N p a B k X d : Int) : Prop where
  total : 0<N
  adj : 0<a
  missing : 0≤B
  bound : p+B+a≤N
  nonneg : 0≤k
  block : (k+1)*a≤p
  upper : 2*a*(X+B)+2*k*a*p-k*(k+1)*a*a ≤ 2*(N-B+p)*p
  lower : (N-p)*(N-p-B+a)-2*p*p+2*k*a*p-k*(k+1)*a*a ≤ 2*a*d

theorem comparison (ks : KahnSaks) (w : World R A K L) (neL : L≠[])
    (ne : x≠y) (xy : ¬R x y) (yx : ¬R y x)
    (s : 0≤j) (z : j≤↑(card A (eligible R x y))) :
    let u := Law.ofPair L x y
    Compare ↑L.length u.P u.b (unfinished R L x y) j
      (offset R L x y) (mean L y-mean L x) := by
  let u := Law.ofPair L x y
  have b : 0<u.b := by
    rw [show u=Law.ofPair L x y from rfl,b_count]
    exact (adjacent w.strict w.lists neL ne xy yx).2
  have c : u.b ≤ success R L x y := by
    rw [show u=Law.ofPair L x y from rfl,←adj w xy]
    apply Finite.mono
    intro f _
    dsimp -failIfUnchanged only
    unfold next
    (repeat' first | split) <;> omega
  have m := account w ne
  have v := upper_raw w ne xy yx
  have t := lower_raw w ne xy b
  obtain ⟨r,l⟩ := reverse_cost ks w ne xy yx s z
  have g : 0≤unfinished R L x y := Finite.positive (fun _ _ => by split <;> omega)
  have p : 0<u.P := by
    have := Int.mul_nonneg s (Int.le_of_lt b)
    change (j+1)*u.b≤u.P at r
    rw [Int.add_mul,Int.one_mul] at r;omega
  change u.b*(_+_-u.neg 0) ≤ _*u.P at v
  change (_-u.P)*(_-u.P-_+u.b) ≤ 2*u.b*(_+u.neg 0) at t
  change 2*u.b*u.neg 0 ≤ 2*u.P*u.P-2*j*u.b*u.P+j*(j+1)*u.b*u.b at l
  change success R L x y=↑L.length-u.P-unfinished R L x y at m
  change Compare ↑L.length u.P u.b (unfinished R L x y) j (offset R L x y) (mean L y-mean L x)
  refine ⟨by omega,b,g,by omega,s,r,?_,?_⟩
  · rw [Int.mul_sub u.b,Int.sub_mul] at v
    change 2*u.b*(_+_)+2*j*u.b*u.P-j*(j+1)*u.b*u.b≤2*(_+u.P)*u.P
    rw [show 2*((↑L.length:Int)-unfinished R L x y+u.P)*u.P=
       2*(↑L.length*u.P-unfinished R L x y*u.P)+2*u.P*u.P by ipoly,
       Int.mul_assoc 2 u.b,Int.mul_assoc 2 u.P]
    rw [Int.mul_assoc 2 u.b,Int.mul_assoc 2 u.P] at l
    omega
  change (_-u.P)*(_-u.P-_+u.b)-2*u.P*u.P+2*j*u.b*u.P-j*(j+1)*u.b*u.b ≤ 2*u.b*_
  rw [Int.mul_add (2*u.b)] at t
  omega

#check Insertion.Cuts.comparison
#print axioms Insertion.Cuts.comparison
end
end Insertion.Cuts
