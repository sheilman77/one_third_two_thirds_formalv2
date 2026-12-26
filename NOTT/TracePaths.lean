import NOTT.TraceSplit

/- Assemble all legal words by alternating free slots and exterior
   entries. No path is merged until its multiplicity is counted. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {x y z : Key R D}

def Outs (R : α → α → Prop) (D : α → Prop) (E : List α) :=
  Well R E ∧ ∀ i ∈ E, ¬ D i

theorem past (r : Outs R D (a::E)) : Outs R D E :=
  ⟨(List.pairwise_cons.mp r.1).2,fun i h => r.2 _ (by simp [h])⟩

theorem forward (o : Strict R) (d : Below R D) (r : Outs R D (a::E))
    (h : le (req o d (a::E)) x) (s : Slot x y q) (v : Valid E x t) :
    Valid (a::E) y (q++a::t) := by
  have n := r.2 a (by simp)
  have c := wholly s
  constructor
  · apply List.pairwise_append.mpr
    refine ⟨s.well,List.pairwise_cons.mpr ⟨?_,v.well⟩,?_⟩
    · intro j k
      rcases (view v _).mp k with m|g
      · have b := x.named _ m
        exact ⟨fun e => n (e.symm ▸ b),fun w => n (d _ _ b w)⟩
      exact (List.pairwise_cons.mp r.1).1 _ g
    · intro i hi j hj
      obtain ⟨b,l⟩ := (s.mem i).mp hi
      have f : x.has j ∨ j ∈ a::E := by
        rcases List.mem_cons.mp hj with e|k
        · exact Or.inr (by simp [e])
        exact ((view v j).mp k).imp_right (List.mem_cons_of_mem _)
      rcases f with m|g
      · exact ⟨fun e => l (e.symm ▸ m),fun w => l (x.ideal _ _ m w)⟩
      exact ⟨fun e => r.2 _ g (e ▸ c _ hi),fun w => l (h _ ⟨c _ hi,j,g,w⟩)⟩
  · have eq : ext D (q++a::t)=ext D q++ext D (a::t) := List.filter_append _ _
    rw [eq,skip_out c,List.nil_append]
    simpa [ext,n] using v.out
  · intro i
    simp only [seen,List.mem_append,List.mem_cons]
    constructor
    · rintro ⟨g,f|rfl|k⟩
      · exact ((s.mem _).mp f).1
      · exact False.elim (n g)
      exact s.inc _ ((v.inside i).mp ⟨g,k⟩)
    intro k
    refine ⟨y.named _ k,?_⟩
    by_cases u : x.has i
    · exact Or.inr (Or.inr ((v.inside i).mpr u).2)
    exact Or.inl ((s.mem _).mpr ⟨k,u⟩)
  · exact fun i g j k m => s.inc i (h i ⟨g,j,k,m⟩)

theorem start : Valid [] x p ↔ Slot (empty R D) x p := by
  constructor
  · intro v
    refine ⟨fun _ h => False.elim h,v.well,?_⟩
    intro i
    simp only [view v i,List.not_mem_nil,or_false,empty,not_false_eq_true,and_true]
  intro v
  refine ⟨v.well,skip_out (wholly v),?_,by simp⟩
  intro i
  constructor
  · exact fun t => ((v.mem i).mp t.2).1
  exact fun t => ⟨x.named _ t,(v.mem i).mpr ⟨t,fun e => e⟩⟩

structure Model (R : α → α → Prop) (A : List α) (D : α → Prop) where
  order : Strict R
  roster : Roster A
  ideal : Below R D
  keys : List (Key R D)
  distinct : keys.Nodup
  complete : ∀ x, x ∈ keys
  spans : Key R D → Key R D → List (List α)
  once : ∀ x y, (spans x y).Nodup
  slots : ∀ x y q, q ∈ spans x y ↔ Slot x y q

def model (o : Strict R) (w : Roster A) (d : Below R D) : Model R A D := by
  let k := finite_keys w R D
  let h := fun x y : Key R D => lists w (Slot x y) (fun _ s => distinct s.well)
  exact ⟨o,w,d,choose k,(choose_spec k).1,(choose_spec k).2,
    fun x y => choose (h x y),fun x y => (choose_spec (h x y)).1,
    fun x y => (choose_spec (h x y)).2⟩

namespace Model
variable (m : Model R A D)

def need (E : List α) := req m.order m.ideal E

def batch (x y : Key R D) (a : α) (L : List (List α)) :=
  L.flatMap (fun p => (m.spans x y).map (fun q => q++a::p))

def paths : List α → Key R D → List (List α)
  | [],y => m.spans (empty R D) y
  | a::E,y => m.keys.flatMap (fun x =>
      if le (m.need (a::E)) x then m.batch x y a (paths E x) else [])

theorem member {L : List (List α)} :
    p ∈ m.batch x y a L ↔ ∃ q t, p=q++a::t ∧ Slot x y q ∧ t ∈ L := by
  simp only [batch,List.mem_flatMap,List.mem_map,m.slots]
  exact ⟨fun ⟨t,v,q,s,h⟩ => ⟨q,t,h.symm,s,v⟩,fun ⟨q,t,h,s,v⟩ => ⟨t,v,q,s,h.symm⟩⟩

theorem all_paths (r : Outs R D E) : p ∈ m.paths E x ↔ Valid E x p := by
  induction E generalizing x p with
  | nil => rw [paths,m.slots,start]
  | cons a E ih =>
    rw [paths,List.mem_flatMap]
    constructor
    · rintro ⟨y,_,u⟩
      split at u
      · obtain ⟨q,t,rfl,s,v⟩ := m.member.mp u
        exact forward m.order m.ideal r (by assumption) s ((ih (past r)).mp v)
      simp at u
    intro v
    obtain ⟨y,q,t,e,l,b,u⟩ := back m.order m.ideal v
    refine ⟨y,m.complete y,?_⟩
    rw [if_pos (show le (m.need (a::E)) y from l)]
    exact m.member.mpr ⟨q,t,e,b,(ih (past r)).mpr u⟩

#print axioms Insertion.Trace.Model.all_paths
end Model
end
end Insertion.Trace
