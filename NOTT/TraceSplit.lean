import NOTT.TraceKeys

/- Split at the latest exterior entry. The cumulative requirement is
   a union of predecessor ideals, including that of the new entry. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {x y z : Key R D}

def ext (D : α → Prop) (p : List α) := p.filter (fun i => decide (¬D i))
def seen (D : α → Prop) (p : List α) := fun i => D i ∧ i ∈ p

def req (o : Strict R) (d : Below R D) (E : List α) : Key R D :=
  ⟨fun i => D i ∧ ∃ j ∈ E, R i j,
   by rintro i k ⟨b,j,u,v⟩ t; exact ⟨d i k b t,j,u,o.trans t v⟩,fun _ h => h.1⟩

structure Valid (E : List α) (x : Key R D) (p : List α) : Prop where
  well : Well R p
  out : ext D p=E
  inside : ∀ i, seen D p i ↔ x.has i
  need : ∀ i, D i → ∀ j ∈ E, R i j → x.has i

structure Slot (x y : Key R D) (q : List α) : Prop where
  inc : le x y
  well : Well R q
  mem : ∀ i, i ∈ q ↔ y.has i ∧ ¬x.has i

theorem ext_iff : a ∈ ext D p ↔ a ∈ p ∧ ¬ D a := by simp [ext]

theorem view (v : Valid E x p) (i : α) : i ∈ p ↔ x.has i ∨ i ∈ E := by
  rw [←v.inside,←v.out,ext_iff]
  unfold seen
  by_cases s : D i <;> simp [s]

theorem wholly (v : Slot x y q) : ∀ i ∈ q, D i :=
  fun _ s => y.named _ ((v.mem _).mp s).1

theorem skip_out (h : ∀ i ∈ q, D i) : ext D q=[] := by
  induction q with
  | nil => rfl
  | cons i q ih =>
    have e := h i (by simp)
    have t := ih (fun j u => h j (by simp [u]))
    simpa [ext,e] using t

theorem isolate (h : ext D p=a::E) :
    ∃ q t, p=q++a::t ∧ (∀ i ∈ q, D i) ∧ ¬ D a ∧ ext D t=E := by
  induction p with
  | nil => simp [ext] at h
  | cons i p ih =>
    by_cases v : D i
    · have t : ext D p=a::E := by simpa [ext,v] using h
      obtain ⟨q,u,r,b,n,w⟩ := ih t
      refine ⟨i::q,u,by rw [r];rfl,?_,n,w⟩
      intro j m
      rcases List.mem_cons.mp m with rfl|z
      · exact v
      exact b _ z
    · have t : i=a ∧ ext D p=E := by simpa [ext,v] using h
      rw [t.1] at v
      exact ⟨[],p,by rw [t.1];rfl,by simp,v,t.2⟩

theorem unique {q' t' : List α} (n : ¬D a)
    (v : ∀ i ∈ q, D i) (r : ∀ i ∈ q', D i)
    (h : q++a::t=q'++a::t') : q=q' ∧ t=t' := by
  induction q generalizing q' with
  | nil =>
    cases q' with
    | nil => simpa using h
    | cons i q' =>
      have e : a=i := (List.cons.inj h).1
      exact False.elim (n (e.symm ▸ r i (by simp)))
  | cons i q ih =>
    cases q' with
    | nil =>
      have e : i=a := (List.cons.inj h).1
      exact False.elim (n (e ▸ v i (by simp)))
    | cons j q' =>
      obtain ⟨e,u⟩ := List.cons.inj h
      obtain ⟨b,c⟩ := ih (fun l m => v l (by simp [m])) (fun l m => r l (by simp [m])) u
      rw [e,b,c];exact ⟨rfl,rfl⟩

theorem identify (v : Valid E x p) (r : Valid E y p) : x=y :=
  same (fun i => (v.inside i).symm.trans (r.inside i))

theorem back (o : Strict R) (d : Below R D) (v : Valid (a::E) y p) :
    ∃ x q t, p=q++a::t ∧ le (req o d (a::E)) x ∧ Slot x y q ∧ Valid E x t := by
  obtain ⟨q,t,r,n,na,f⟩ := isolate v.out
  subst p
  obtain ⟨u,s,l⟩ := List.pairwise_append.mp v.well
  obtain ⟨b,w⟩ := List.pairwise_cons.mp s
  have e : ∀ i, y.has i ↔ i ∈ q ∨ seen D t i := by
    intro i
    rw [←v.inside]
    simp only [seen,List.mem_append,List.mem_cons]
    constructor
    · rintro ⟨g,c|rfl|j⟩
      · exact Or.inl c
      · exact False.elim (na g)
      · exact Or.inr ⟨g,j⟩
    rintro (c|⟨g,j⟩)
    · exact ⟨n i c,Or.inl c⟩
    exact ⟨g,Or.inr (Or.inr j)⟩
  have down : Below R (seen D t) := by
    intro i j h m
    have z := y.ideal i j ((e j).mpr (Or.inr h)) m
    exact ((e i).mp z).resolve_left (fun g => (l i g j (by simp [h.2])).2 m)
  let x : Key R D := ⟨seen D t,down,fun _ h => h.1⟩
  have a1 : le (req o d (a::E)) x := by
    rintro i ⟨g,j,k,m⟩
    have c := v.need i g j k m
    apply ((e i).mp c).resolve_left
    intro hi
    apply (l i hi j _).2 m
    rcases List.mem_cons.mp k with rfl|k
    · simp
    rw [←f] at k
    exact List.mem_cons_of_mem _ (ext_iff.mp k).1
  refine ⟨x,q,t,rfl,a1,⟨fun i z => (e i).mpr (Or.inr z),u,?_⟩,w,f,fun _ => Iff.rfl,?_⟩
  · intro i
    constructor
    · exact fun g => ⟨(e i).mpr (Or.inl g),fun k => (l i g i (by simp [k.2])).1 rfl⟩
    rintro ⟨g,k⟩
    exact ((e i).mp g).resolve_right k
  · intro i g j k m
    exact a1 i ⟨g,j,List.mem_cons_of_mem _ k,m⟩

#print axioms Insertion.Trace.back
end
end Insertion.Trace
