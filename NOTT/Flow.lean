import NOTT.Sparse

/- Replace all prefix rows at once. A signed coefficient is sent
   along each legal named edge. The certificate need only exhibit
   local balances, never a path enumeration for the substitution. -/
namespace Insertion.Score
open Rank Rank.One Ranked Trace Certificate Finite Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 32000
variable {α : Type} {R : α → α → Prop} {D : α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {i j k n : Nat}

open Ideals
variable {x y : Key R D} {a : α}

def start (A : List α) (K : Nat) (L : List (α → Int)) (x : Key R D) :=
  remaining R A K L (rest x.has)
def stop (A : List α) (K : Nat) (L : List (α → Int)) (x : Key R D) :=
  exterior R A K L D (rest x.has)

def Can (x : Key R D) (a : α) := D a ∧ Available R (rest x.has) a

def grow (x : Key R D) (a : α) (v : Can x a) : Key R D where
  has i := x.has i ∨ i=a
  ideal := by
    rintro i j (u|rfl) t
    · exact Or.inl (x.ideal i j u t)
    exact Or.inl (Classical.byContradiction (fun g => v.2.2 i g t))
  named := by
    rintro i (u|rfl)
    · exact x.named _ u
    exact v.1

theorem residual (v : Can x a) : rest (grow x a v).has=drop (rest x.has) a := by
  funext j;apply propext
  exact not_or

def next (A : List α) (x y : Key R D) :=
  tally A (fun i => if h : Can x i then (if y=grow x i h then 1 else 0) else 0)

theorem outgoing (m : Model R A D) (K : Nat) (L : List (α → Int)) (x : Key R D) :
    start A K L x=stop A K L x +
      tally m.keys (fun y => next A x y*start A K L y) := by
  have e : tally m.keys (fun y => next A x y*start A K L y) =
      tally m.keys (fun y => tally A (fun i =>
        if h : Can x i then (if y=grow x i h then start A K L y else 0) else 0)) := by
    apply equal
    intro y _
    rw [next,Int.mul_comm,←scale]
    apply equal
    intro i _
    by_cases b : Can x i
    · by_cases p : y=grow x i b <;> simp [b,p]
    simp [b]
  rw [e,swap m.keys A (fun y i =>
      if h : Can x i then (if y=grow x i h then start A K L y else 0) else 0)]
  unfold start stop
  rw [recursion R A K L D (rest x.has)]
  congr 1
  apply equal
  intro i _
  by_cases h : Can x i
  · let z := grow x i h
    have t : (fun y => if v : Can x i then
        (if y=grow x i v then remaining R A K L (rest y.has) else 0) else 0) =
        (fun y => if y=z then remaining R A K L (rest z.has) else 0) := by
      funext y
      rw [dif_pos h]
      by_cases a : y=z
      · subst y;simp [z]
      simp only [z] at a ⊢
      rw [if_neg a,if_neg a]
    rw [t,pick m.distinct,if_pos (m.complete _),named,if_pos h.1,take_next K A L h.2]
    unfold z;rw [residual]
  simp only [dif_neg h,zero]
  rw [named]
  split
  · rename_i v
    exact if_neg (fun s => h ⟨v,s⟩)
  rfl

structure Balance (m : Model R A D) (L : List (α → Int))
    (u v t c : Key R D → Int) : Prop where
  incoming : ∀ y, t y=u y+tally m.keys (fun x => t x*next A x y)
  emit : ∀ y, t y+v y=c y*number R A L y.has

theorem flow (m : Model R A D) (w : World R A K L)
    {u v t c : Key R D → Int} (b : Balance m L u v t c) :
    tally m.keys (fun y => c y*total R D L (.initial y.has)) =
    tally m.keys (fun x => u x*start A K L x+v x*stop A K L x) := by
  let W := @start α R D A K L
  let P := @stop α R D A K L
  have v1 : tally m.keys (fun y => c y*total R D L (.initial y.has)) =
      tally m.keys (fun x => t x*P x + v x*P x) := by
    apply equal
    intro y _
    simp only [total,Feature.value]
    rw [w.event y.ideal y.named,←Int.mul_assoc,←b.emit,Int.add_mul]
    rfl
  have a : tally m.keys (fun y => t y*W y) =
      tally m.keys (fun y => u y*W y) +
      tally m.keys (fun y => tally m.keys (fun x => t x*next A x y*W y)) := by
    rw [←plus]
    apply equal
    intro y _
    rw [b.incoming y,Int.add_mul]
    congr 1
    rw [Int.mul_comm,←scale]
    exact equal (fun _ _ => Int.mul_comm _ _)
  rw [swap m.keys m.keys (fun y x => t x*next A x y*W y)] at a
  have d : tally m.keys (fun x => t x*W x) =
      tally m.keys (fun x => t x*P x) +
      tally m.keys (fun x => tally m.keys (fun y => t x*next A x y*W y)) := by
    rw [←plus]
    apply equal;intro x _
    change t x*start A K L x=_
    rw [outgoing m,Int.mul_add,←scale]
    simp only [Int.mul_assoc,W,P]
  have z : tally m.keys (fun x => t x*P x)=tally m.keys (fun x => u x*W x) := by omega
  rw [v1,plus,z,plus m.keys (fun x => u x*start A K L x) (fun x => v x*stop A K L x)]

#print axioms Insertion.Score.outgoing
#print axioms Insertion.Score.flow
end
end Insertion.Score
