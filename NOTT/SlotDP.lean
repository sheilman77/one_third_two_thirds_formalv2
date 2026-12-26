import NOTT.TraceCost

/- A free slot can be counted by deleting its last named point.
   The recurrence computes both multiplicities and total charges.
   No enumeration of all permutations is required of a certificate. -/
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

def pop (y : Key R D) (a : α) (h : Peak R y.has a) : Key R D :=
  ⟨drop y.has a,below_drop y.ideal h,fun _ k => y.named _ k.1⟩

def optionAt (x y : Key R D) (a : α) := Peak R y.has a ∧ ¬x.has a

theorem possible (o : Strict R) (s : Slot x y (a::q)) : optionAt x y a := by
  have t := (s.mem a).mp (by simp)
  refine ⟨⟨t.1,?_⟩,t.2⟩
  intro i j k
  have n : ¬x.has i := fun h => t.2 (x.ideal _ _ h k)
  rcases List.mem_cons.mp ((s.mem i).mpr ⟨j,n⟩) with rfl|h
  · exact o.irrefl _ k
  exact ((List.pairwise_cons.mp s.well).1 _ h).2 k

theorem reduceSlot (h : optionAt x y a) :
    Slot x y (a::q) ↔ Slot x (pop y a h.1) q := by
  constructor
  · intro s
    obtain ⟨head,tail⟩ := List.pairwise_cons.mp s.well
    refine ⟨sub_drop s.inc h.2,tail,?_⟩
    intro i
    constructor
    · intro j
      have t := (s.mem i).mp (List.mem_cons_of_mem _ j)
      exact ⟨⟨t.1,Ne.symm (head i j).1⟩,t.2⟩
    intro j
    exact (List.mem_cons.mp ((s.mem i).mpr ⟨j.1.1,j.2⟩)).resolve_left j.1.2
  intro s
  refine ⟨fun i t => (s.inc i t).1,List.pairwise_cons.mpr ⟨?_,s.well⟩,?_⟩
  · intro i j
    have k := ((s.mem i).mp j).1
    exact ⟨Ne.symm k.2,h.1.2 _ k.1⟩
  intro i
  rw [List.mem_cons,s.mem]
  change (i=a ∨ (y.has i ∧ i≠a) ∧ ¬x.has i) ↔ _
  by_cases e : i=a
  · subst i;simp [h.1.1,h.2]
  simp [e]

variable (m : Model R A D)

theorem sum_last (ne : x≠y) (f : List α → Int) :
    tally (m.spans x y) f = tally A (fun a =>
      if h : optionAt x y a then
        tally (m.spans x (pop y a h.1)) (fun q => f (a::q)) else 0) := by
  have v : tally (m.spans x y) f =
      tally (m.spans x y) (fun q => tally A (fun i => if q.head?=some i then f q else 0)) := by
    apply equal
    intro q t
    have s := (m.slots _ _ _).mp t
    cases q with
    | nil =>
      exfalso
      apply ne;apply same
      intro i
      exact ⟨s.inc _,fun k => by
        apply Classical.byContradiction
        intro z
        exact List.not_mem_nil ((s.mem i).mpr ⟨k,z⟩)⟩
    | cons a q =>
      simp only [List.head?_cons,Option.some.injEq,eq_comm (a:=a),pick m.roster.unique,
        if_pos (m.roster.covers _)]
  rw [v,swap]
  apply equal
  intro a _
  by_cases h : optionAt x y a
  · rw [dif_pos h,←mapped _ (List.cons a) f]
    refine Eq.trans ?_ (slice List.head? (some a) f (m.once x y) ?_ ?_)
    · apply equal
      intro q _
      by_cases j : q.head?=some a <;> simp [j]
    · apply List.Pairwise.map (R:=fun i j => i≠j)
      · intro i j t w
        exact t (List.cons.inj w).2
      exact m.once _ _
    intro q
    cases q with
    | nil => simp
    | cons i q =>
      by_cases e : i=a
      · subst i
        simp [m.slots,reduceSlot h]
      simp [e,Ne.symm e]
  rw [dif_neg h]
  apply Eq.trans _ (Finite.zero (m.spans x y))
  apply equal
  intro q t
  apply if_neg
  intro j
  cases q with
  | nil => contradiction
  | cons i q =>
    have e : i=a := Option.some.inj j
    subst i
    exact h (possible m.order ((m.slots _ _ _).mp t))

#print axioms Insertion.Trace.Model.sum_last

def total (r : Rate α) (x y : Key R D) := tally (m.spans x y) (r.charge x.has)

def liftLast (A : List α) (x y : Key R D) (f : Key R D → α → Int) :=
  tally A (fun a => if h : optionAt x y a then f (pop y a h.1) a else 0)

theorem ways_dp (ne : x≠y) :
    m.ways x y = liftLast A x y (fun z _ => m.ways x z) := by
  simp only [ways,←count,liftLast]
  exact m.sum_last ne (fun _ => 1)

theorem total_dp (r : Rate α) (ne : x≠y) :
    m.total r x y = liftLast A x y
      (fun z a => m.total r x z + m.ways x z * r.edge z.has a) := by
  unfold total liftLast
  rw [m.sum_last ne]
  apply equal
  intro a _
  split
  · rename_i h
    let z := pop y a h.1
    let v := r.edge z.has a
    change tally (m.spans x z) (fun q => r.charge x.has (a::q)) =
      tally (m.spans x z) (r.charge x.has) + ↑(m.spans x z).length * v
    rw [←const,←plus]
    apply equal
    intro q t
    have s := (m.slots _ _ _).mp t
    have b : (fun i => x.has i ∨ i ∈ q) = z.has := by
      funext i;apply propext
      rw [s.mem]
      constructor
      · exact fun k => k.elim (s.inc _) And.left
      intro k
      by_cases d : x.has i
      · exact Or.inl d
      exact Or.inr ⟨k,d⟩
    rw [Rate.charge,b]
  rfl

/-- Any proposed slot tables satisfying the local equations agree
    on every entry with the exact enumerations. Diagonal entries
    include the empty path, before removing it for the strict net. -/
theorem slot_dp (r : Rate α) (w c : Key R D → Key R D → Int)
    (base : ∀ x, w x x=1 ∧ c x x=0)
    (step : ∀ x y, x≠y →
      w x y = liftLast A x y (fun z _ => w x z) ∧
      c x y = liftLast A x y (fun z a => c x z + w x z * r.edge z.has a))
    (x y : Key R D) : m.ways x y=w x y ∧ m.total r x y=c x y := by
  suffices ∀ k (y : Key R D), card A y.has=k → m.ways x y=w x y ∧ m.total r x y=c x y from
    this _ y rfl
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro y e
    by_cases n : x=y
    · subst y
      rw [(base x).1,(base x).2]
      simp [ways,total,m.diag,Finite.cons,Finite.nil,Rate.charge]
    have b : ∀ a (h : optionAt x y a),
        let z := pop y a h.1
        m.ways x z=w x z ∧ m.total r x z=c x z := by
      intro a h
      have f := card_drop m.roster h.1.1
      exact ih _ (show card A (drop y.has a) < k by omega) (pop y a h.1) rfl
    rw [m.ways_dp n,m.total_dp r n,(step x y n).1,(step x y n).2]
    constructor
    · apply equal
      intro a _
      split
      · rename_i h
        exact (b a h).1
      rfl
    apply equal
    intro a _
    split
    · rename_i h
      simp only [(b a h).1,(b a h).2]
    rfl

#print axioms Insertion.Trace.Model.ways_dp
#print axioms Insertion.Trace.Model.total_dp
#print axioms Insertion.Trace.Model.slot_dp

end Model
end
end Insertion.Trace
