import NOTT.TraceCost
set_option backward.isDefEq.respectTransparency false

/- A matrix identity for a single transition, including the diagonal
   case where the free slot remains empty. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {x y z : Key R D}

namespace Model
variable (m : Model R A D)

variable (r : Rate α)

theorem combine (f g : Key R D → Int) (b : Key R D) (z : Int)
    (diag : f b=z) (diag' : g b=0) (off : ∀ a, a ≠ b → f a=g a) :
    tally m.keys f=z+tally m.keys g := by
  have e : tally m.keys f=tally m.keys (fun a => (if a=b then z else 0)+g a) := by
    apply equal
    intro i _
    by_cases h : i=b
    · subst i;simp [diag,diag']
    simp [h,off _ h]
  rw [e,plus _ (fun a => if a=b then z else 0) g,pick m.distinct,if_pos (m.complete _)]

theorem matrix_count (g : Key R D) (u : State (Key R D)) (y : Key R D) :
    ((m.net r).step g u).count y =
      tally m.keys (fun x => if le g x then m.ways x y*u.count x else 0) := by
  symm
  apply m.combine _ (fun x => (m.net r).ways x y*((m.net r).keep g u).count x)
    y (((m.net r).keep g u).count y)
  · simp [Net.keep,net,ways,m.diag]
  · simp [net]
  intro i h
  by_cases c : le g i <;> simp [Net.keep,net,h,c]

theorem matrix_cost (g : Key R D) (u : State (Key R D)) (y : Key R D) :
    ((m.net r).step g u).cost y =
      tally m.keys (fun x =>
        if le g x then m.ways x y*u.cost x + m.pay r x y*u.count x else 0) := by
  let v := (m.net r).keep g u
  let N := m.net r
  change v.cost y+(N.price y*v.count y+
    tally m.keys (fun x => N.ways x y*v.cost x+N.pay x y*v.count x))=_
  rw [←Int.add_assoc]
  symm
  apply m.combine _ _ y _
  · by_cases c : le g y <;>
      simp [v,N,Net.keep,net,ways,m.diag,pay,Finite.cons,Finite.nil,Rate.charge,c]
  · simp [N,net]
  intro i h
  by_cases c : le g i <;> simp [v,N,Net.keep,net,h,c]

theorem transition (h : Outs R D (a::E)) :
    m.state r (a::E) =
      (m.net r).step (m.need (a::E)) (withFirst r E (m.state r E)) := by
  apply Transfer.ext
  · intro y
    rw [matrix_count]
    change (↑(m.paths (a::E) y).length:Int)=_
    rw [←count,paths,flat]
    apply equal
    intro x _
    by_cases b : le (m.need (a::E)) x
    · rw [if_pos b,if_pos b,count,batch_count]
      rfl
    rw [if_neg b,if_neg b,Finite.nil]
  · intro y
    rw [matrix_cost]
    change tally (m.paths (a::E) y) (r.score D)=_
    rw [paths,flat]
    apply equal
    intro x _
    by_cases b : le (m.need (a::E)) x
    · rw [if_pos b,if_pos b,m.batch_cost r h]
      rfl
    rw [if_neg b,if_neg b,Finite.nil]

def first (g : Key R D) :=
  (m.net r).step g (withFirst r [] (m.state r []))

def allowed (Q : Key R D → Prop) (E : List α) :=
  ∀ i, E.getLast?=some i → Q (m.need [i])

theorem later (Q : Key R D → Prop)
    (proof : ∀ g, Q g → (m.net r).Safe g (m.first r g))
    (h : Outs R D E) (p : m.allowed Q E) (ne : E ≠ []) :
    (m.net r).Safe (m.need E) (m.state r E) := by
  induction E with
  | nil => contradiction
  | cons a E ih =>
    rw [m.transition r h]
    cases E with
    | nil => exact proof _ (p a rfl)
    | cons b E =>
      have v : m.allowed Q (b::E) := fun i t => p i (by simpa using t)
      have s := ih (past h) v (by simp)
      have e : withFirst r (b::E) (m.state r (b::E)) = m.state r (b::E) := by
        apply Transfer.ext
        · intro i;rfl
        intro i;simp [withFirst,Rate.bonus]
      rw [e]
      intro gs c
      apply s (m.need (a::b::E)::gs)
      rw [Net.chain]
      exact ⟨by rintro i ⟨u,j,k,t⟩;exact ⟨u,j,List.mem_cons_of_mem _ k,t⟩,c⟩

theorem interleavings (Q : Key R D → Prop)
    (proof : ∀ g, Q g → (m.net r).Safe g (m.first r g))
    (base : 0 ≤ (withFirst r [] (m.state r [])).cost (full m.ideal))
    (h : Outs R D E) (p : m.allowed Q E) :
    0 ≤ tally (m.paths E (full m.ideal)) (r.finish D) := by
  by_cases n : E=[]
  · subst E
    have w : tally (m.paths [] (full m.ideal)) (r.finish D)=
        tally (m.paths [] (full m.ideal)) (fun t => r.score D t+r.bonus [] D) := by
      apply equal
      intro t ht
      rw [Rate.finish,((m.all_paths h).mp ht).out]
    rw [w,plus _ (r.score D) (fun _ => r.bonus [] D),const,Int.mul_comm]
    exact base
  have s := m.later r Q proof h p n [] (by trivial)
  have w : tally (m.paths E (full m.ideal)) (r.finish D) =
      tally (m.paths E (full m.ideal)) (r.score D) := by
    apply equal
    intro t ht
    rw [Rate.finish,((m.all_paths h).mp ht).out,Rate.bonus,if_neg n,Int.add_zero]
  rw [w]
  exact s

#print axioms Insertion.Trace.Model.transition
#print axioms Insertion.Trace.Model.interleavings
end Model
end
end Insertion.Trace
