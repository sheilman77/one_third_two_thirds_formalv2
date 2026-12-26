import NOTT.TwoExits
set_option backward.isDefEq.respectTransparency false
/- A residual choice bound using the unconditional wait. In particular,
   a sole predecessor of label two gives more than 1/50. -/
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


def Sole (R : α → α → Prop) (a b : α) := ∀ t, R t b ↔ t=a

theorem alone_available (s : Sole R a b) (o : Strict R) : Available R (skip a) b := by
  have h := (s a).mpr rfl
  exact ⟨⟨trivial,fun e => o.irrefl a (e ▸ h)⟩,fun t ht v => ht.2 ((s t).mp v)⟩

theorem wait_sole (w : World R A K L) (s : Sole R a b) :
    W R L b = mean L b - mean L a := by
  unfold W mean
  rw [←minus]
  apply equal
  intro f v
  have l := (w.lists.exactList _).mp v
  have q : Lower R id f b (f a+1) := by
    refine ⟨by have := l.bound a;omega,?_,Or.inr ⟨a,(s a).mpr rfl,rfl⟩⟩
    intro t ht
    rw [(s t).mp ht];omega
  rw [Rank.wait,q.eq]
  omega

theorem factor (w : World R A K L) (l : 0 < (L.length:Int))
    (d : Below (rev R) U) (h : Available R U b) {m t : Int}
    (mt : 0≤m) (s : m*(mean L b+W R L b) ≤ t*↑L.length) :
    m*remaining R A K L U ≤ t*remaining R A K L (drop U b) := by
  have x := Int.mul_le_mul_of_nonneg_left (w.first_choice d h) mt
  have y := Int.mul_le_mul_of_nonneg_right s (Int.le_of_lt
    (show 0 < remaining R A K L (drop U b) from w.dual_world.pos (above d h)))
  rw [Int.mul_left_comm m (↑L.length:Int),←Int.mul_assoc m (mean L b+W R L b)] at x
  rw [Int.mul_comm t,Int.mul_assoc (↑L.length:Int)] at y
  exact Int.le_of_mul_le_mul_left (Int.le_trans x y) l

theorem fifty (w : World R A K L) (p : Profile R K L g)
    (d : Below (rev R) U) (h : Available R U b) (s : Sole R (g 1) b) :
    remaining R A K L U ≤ 50*remaining R A K L (drop U b) := by
  have a := (p.bounds (i:=1) (by have := p.many;omega)).1.2
  simp only [Ranked.error,Int.natCast_one,Int.one_mul] at a
  obtain ⟨i,v,rfl⟩ := p.cover b
  have t := (p.bounds v).2.1
  have r := wait_sole w s
  have z := p.hyp.size
  have q := factor w z d h (m:=1) (t:=50) (by decide) (by omega)
  rwa [Int.one_mul] at q

#print axioms Insertion.Opening.fifty
end
end Insertion.Opening
