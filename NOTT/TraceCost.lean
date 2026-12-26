import NOTT.TraceUnique

/- Local score rule. A constant at the root, a charge for each named
   edge, an exterior price, and a bonus only at the first exterior. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {x y z : Key R D}

structure Rate (α : Type) where
  root : Int
  edge : (α → Prop) → α → Int
  price : (α → Prop) → Int
  first : (α → Prop) → Int

namespace Rate
variable (r : Rate α)

def bonus (E : List α) (H : α → Prop) := if E=[] then r.first H else 0

def score (D : α → Prop) : List α → Int
  | [] => r.root
  | i::p => score D p +
    if D i then r.edge (seen D p) i else r.price (seen D p)+r.bonus (ext D p) (seen D p)

def charge (H : α → Prop) : List α → Int
  | [] => 0
  | i::q => charge H q + r.edge (fun j => H j ∨ j ∈ q) i

def finish (D : α → Prop) (p : List α) := r.score D p + r.bonus (ext D p) D

theorem append (h : ∀ i ∈ q, D i) (t : List α) :
    r.score D (q++t) = r.score D t + r.charge (seen D t) q := by
  induction q with
  | nil => simp [score,charge]
  | cons i q ih =>
    have v := h i (by simp)
    have p : ∀ j ∈ q, D j := fun j k => h _ (by simp [k])
    have e : seen D (q++t)=(fun j => seen D t j ∨ j ∈ q) := by
      funext j;apply propext
      by_cases z : j ∈ q
      · simp [seen,z,p j z]
      simp [seen,z]
    rw [List.cons_append,score,if_pos v,e,ih p,charge,Int.add_assoc]

theorem join_cost (v : Valid E x t) (n : ¬D a) (s : Slot x y q) :
    r.score D (q++a::t) = r.score D t + r.bonus E x.has +
      (r.price x.has+r.charge x.has q) := by
  have h : seen D t=x.has := funext (fun i => propext (v.inside i))
  have g : seen D (a::t)=seen D t := by
    funext j;by_cases b : j=a
    · subst j;simp [seen,n]
    simp [seen,b]
  rw [r.append (wholly s),score,if_neg n,g,h,v.out];omega

end Rate
namespace Model
variable (m : Model R A D) (r : Rate α)

def ways (x y : Key R D) : Int := ↑(m.spans x y).length

def pay (x y : Key R D) :=
  tally (m.spans x y) (fun q => r.price x.has+r.charge x.has q)

def net : Net (Key R D) where
  keys := m.keys
  last := full m.ideal
  le := le
  refl := fun _ _ h => h
  trans := fun h k i v => k i (h i v)
  final := fun x => x.named
  size := fun x => card A x.has
  bound := fun x => size_mono x.named _
  ways := fun x y => if x=y then 0 else m.ways x y
  pay := fun x y => if x=y then 0 else m.pay r x y
  price := fun x => r.price x.has
  triangular := by
    intro x _ y
    by_cases e : x=y
    · simp [e]
    by_cases h : m.spans x y=[]
    · left;simp [ways,pay,h,Finite.nil]
    obtain ⟨q,b⟩ := List.exists_mem_of_ne_nil _ h
    exact Or.inr (m.strict b e)
  counts := by intro x _ y;unfold ways;split <;> omega

theorem graded (h : r.price D=0) : (m.net r).Graded where
  price := h
  only := fun i e => same (fun j => ⟨i.named _,e j⟩)
  bridge := fun _ _ e n => Trace.bridge m.order m.roster e n

def state (E : List α) : State (Key R D) :=
  ⟨fun x => ↑(m.paths E x).length,fun x => tally (m.paths E x) (r.score D)⟩

def withFirst (E : List α) (v : State (Key R D)) : State (Key R D) :=
  ⟨v.count,fun x => v.cost x+r.bonus E x.has*v.count x⟩

theorem count {L : List (List α)} : tally L (fun _ => 1)=(L.length:Int) := by
  rw [const,Int.mul_one]

theorem batch_count {L : List (List α)} :
    (↑(m.batch x y a L).length:Int)=m.ways x y*↑L.length := by
  rw [←count,batch,flat]
  simp only [mapped,count,ways]
  rw [const,Int.mul_comm]

theorem batch_cost (v : Outs R D (a::E)) :
    tally (m.batch x y a (m.paths E x)) (r.score D) =
      m.ways x y*(withFirst r E (m.state r E)).cost x + m.pay r x y*(m.state r E).count x := by
  rw [batch,flat]
  have e : tally (m.paths E x) (fun t =>
      tally ((m.spans x y).map (fun q => q++a::t)) (r.score D)) =
      tally (m.paths E x) (fun t => m.ways x y*(r.score D t + r.bonus E x.has)+m.pay r x y) := by
    apply equal
    intro t ht
    rw [mapped]
    have b := (m.all_paths (past v)).mp ht
    apply Eq.trans (b:=tally (m.spans x y) (fun q =>
      (r.score D t+r.bonus E x.has)+(r.price x.has+r.charge x.has q)))
    · exact equal (fun q hq => r.join_cost b (v.2 _ (by simp)) ((m.slots _ _ _).mp hq))
    rw [plus (m.spans x y) (fun _ => r.score D t+r.bonus E x.has)
      (fun q => r.price x.has+r.charge x.has q),const]
    rfl
  rw [e,plus (m.paths E x) (fun t => m.ways x y*(r.score D t + r.bonus E x.has))
    (fun _ => m.pay r x y),scale,plus _ (r.score D) (fun _ => r.bonus E x.has),const,const]
  simp only [withFirst,state];ipoly

#print axioms Insertion.Trace.Model.batch_cost
end Model
end
end Insertion.Trace
