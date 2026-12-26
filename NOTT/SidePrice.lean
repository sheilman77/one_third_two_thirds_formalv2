import NOTT.TriadGate
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Opening
open Rank Rank.One Ideals Classical Finite
open Ranked (rev)
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}
variable {U H : α → Prop} {a b c : α}

open Cuts (race)
variable {S V : α → Prop} {t : α}

structure Price (N E U V : Int) : Prop where
  ratio : 3326*U≤3337*V
  floor : 37*E≤36*V
  size : 3326*N≤10000*V
  upper : 3326*N≤20022*E

theorem Near.both {N T B E h1 h2 h3 : Int} (q : Near N T B E h1 h2 h3)
    (e : 33*E≤32*T ∨ 33*E≤32*B) : Price N E T B ∧ Price N E B T := by
  obtain ⟨a,b,c,d,e1,e2,_,_,_,_⟩ := q
  exact ⟨⟨by omega,by omega,by omega,by omega⟩,⟨by omega,by omega,by omega,by omega⟩⟩

theorem Price.race_limit {N E U V P : Int} (q : Price N E U V)
    (h : 10000*(3*P+(V-E))≤3337*N) : 100000*P≤33555*E := by
  obtain ⟨_,_,l,r⟩ := q
  omega

theorem single_floor {E V B : Int} (q : 37*E≤36*V) (u : 0<E) (v : 0<V)
    (t : E*(V-E)≤B*V) : E≤37*B := by
  have a := Int.mul_le_mul_of_nonneg_left (show V≤37*(V-E) by omega) (Int.le_of_lt u)
  apply Int.le_of_mul_le_mul_right _ v
  rw [Int.mul_left_comm E 37] at a
  rw [Int.mul_assoc]
  exact Int.le_trans a (Int.mul_le_mul_of_nonneg_left t (by decide))

theorem exclusive {t' : α} (w : World R A K L) (l : Gate R S U t) (r : Gate R S V t')
    (p : S x) (q : S y) (n : x≠y)
    (v : Available R U x) (u : Available R V y) (s : Single R V t' y)
    (c : Price (↑L.length) (remaining R A K L S) (remaining R A K L U) (remaining R A K L V))
    (h : 10000*(3*race R A K L y x S+(remaining R A K L V-remaining R A K L S))≤
      3337*↑L.length) : False := by
  have e : 0<remaining R A K L S := w.dual_world.pos l.downmost
  have a : 0<remaining R A K L V := w.dual_world.pos r.down
  have f := l.option w p v
  have g := r.benefit w q u s
  have m := single_floor c.floor e a g
  have b := Int.le_trans (Int.mul_le_mul_of_nonneg_left f (show (0:Int)≤3326 by decide)) c.ratio
  have j := Cuts.race_first w r.downmost (r.stays q u) p (Ne.symm n)
  have t := Cuts.Passage.singleton w.dual_world
    (show Cuts.Passage.Start (rev R) S x y from ⟨l.downmost,l.stays p v,r.stays q u,n⟩)
    (Int.le_of_lt a) b g m (by rw [Cuts.Passage.start_race];exact j)
  rw [Cuts.Passage.start_race] at t
  exact Int.not_le_of_gt t (c.race_limit h)

namespace Triad
variable (h : Triad R a b c) (w : World R A K L)
include h w
theorem sandwich (p : skip3 a b c x) (q : skip3 a b c y) (n : y≠x) (v : rare L x y) :
    let F := race R A K L y x
    10000*(2*F (skip2 a b)+F (skip2 a c))≤3337*↑L.length := by
  have ay := Ne.symm q.1.1.2
  have ax := Ne.symm p.1.1.2
  have by0 := Ne.symm q.1.2
  have bx := Ne.symm p.1.2
  have m := Cuts.race_open w everything (avail h.left trivial) (avail h.right trivial) h.ab
    trivial trivial n ay ax by0 bx
  have u := Cuts.race_skip w h.db h.left_skip ⟨trivial,q.1.2⟩ ⟨trivial,p.1.2⟩ n ay ax
  rw [flip_skip] at u
  have t := Cuts.race_open w h.da h.right_skip (alone_available h.child w.strict) h.bc
    q.1.1 p.1.1 n by0 bx (Ne.symm q.2) (Ne.symm p.2)
  have r := race_rare w v
  dsimp -failIfUnchanged only
  unfold skip2 skip at *
  omega
#print axioms Insertion.Opening.exclusive
#print axioms Insertion.Opening.Triad.sandwich
end Triad
end
end Insertion.Opening
