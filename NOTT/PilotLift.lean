import NOTT.PilotData
namespace Insertion.Pilot
open Transfer Score.Check
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 30000000

open Ranked Trace Ideals Classical
noncomputable section
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {K : Nat} {L : List (α → Int)} {g : Nat → α} {D : α → Prop}

open Finite
variable {x y : Key R D}

variable (p : Profile R K L g) (len : 3 ≤ K) (h : Shape R D g)

def pt (g : Nat → α) (i : J) := g i.val

include p len in
theorem inj {i j : J} (e : pt g i=pt g j) : i=j := by
  apply Fin.ext
  unfold pt at e
  by_cases a : i.val<j.val
  · have := p.sorted _ _ a (by omega);rw [e] at this;omega
  by_cases a : j.val<i.val
  · have := p.sorted _ _ a (by omega);rw [e] at this;omega
  omega

include p len in
theorem in_map (q : List J) (i : J) : pt g i ∈ q.map (pt g) ↔ i ∈ q := by
  rw [List.mem_map]
  exact ⟨fun ⟨j,u,e⟩ => inj p len e ▸ u,fun u => ⟨i,u,rfl⟩⟩

include p len in
theorem map_inj {u v : List J} (e : u.map (pt g)=v.map (pt g)) : u=v := by
  induction u generalizing v with
  | nil => simpa using e.symm
  | cons a u ih =>
    cases v with
    | nil => simp at e
    | cons b v =>
      obtain ⟨f,k⟩ := List.cons.inj e
      rw [inj p len f,ih k]

include h in
theorem name {z : α} (u : D z) : ∃ i, pt g i=z := by
  rw [h.labels] at u
  obtain ⟨i,w,rfl⟩ := u;exact ⟨⟨i,w⟩,rfl⟩

include h in
theorem lift_list {q : List α} (u : ∀ i ∈ q, D i) : ∃ v, List.map (pt g) v=q := by
  induction q with
  | nil => exact ⟨[],rfl⟩
  | cons i q ih =>
    obtain ⟨v,rfl⟩ := ih (fun j k => u j (by simp [k]))
    obtain ⟨a,rfl⟩ := name h (u i (by simp))
    exact ⟨a::v,rfl⟩

include p len h
theorem pair (i j : J) : R (pt g i) (pt g j) ↔ pred i j := by
  rcases tiny j with rfl|rfl|rfl
  · exact iff_of_false (h.a _) (fun q => absurd q.2 (by decide))
  · exact iff_of_false (h.b _) (fun q => absurd q.2 (by decide))
  rw [show pt g 2=g 2 from rfl,h.c]
  exact ⟨fun e => ⟨inj p len (j:=1) e,rfl⟩,by rintro ⟨rfl,_⟩;rfl⟩

theorem lists {q : List J} :
    Well R (q.map (pt g)) ↔ Well pred q := by
  unfold Well
  rw [List.pairwise_map]
  have e : ∀ i j, (pt g i≠pt g j) ↔ i≠j :=
    fun _ _ => ⟨fun t a => t (congrArg _ a),fun t a => t (inj p len a)⟩
  simp only [pair p len h,e]

theorem slot {q : List J} :
    Slot x y (q.map (pt g)) ↔ q ∈ records (code g x) (code g y) := by
  rw [fits]
  constructor
  · intro d
    refine ⟨(h.order _ _).mp d.inc,(lists p len h).mp d.well,?_⟩
    intro i
    rw [←in_map p len,d.mem]
    exact (and_congr (h.member y i.val i.isLt) (not_congr (h.member x i.val i.isLt)))
  rintro ⟨b,w,c⟩
  refine ⟨(h.order _ _).mpr b,(lists p len h).mpr w,?_⟩
  intro z
  by_cases e : D z
  · obtain ⟨i,rfl⟩ := name h e
    rw [in_map p len,c]
    exact (and_congr (h.member y i.val i.isLt) (not_congr (h.member x i.val i.isLt))).symm
  constructor
  · intro a
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp a
    exact False.elim (e (h.named _ i.isLt))
  exact fun u => False.elim (e (y.named z u.1))

theorem regroup (m : Model R A D) (v : x ≠ y) (f : List α → Int) :
    tally (m.spans x y) f=tally (records (code g x) (code g y)) (fun q => f (q.map (pt g))) := by
  rw [←mapped _ (List.map (pt g)) f]
  apply same_tally (m.once x y)
  · apply List.Pairwise.map (R:=fun x y => x ≠ y)
    · exact fun _ _ a e => a (map_inj p len e)
    exact (checkedData _ _ (fun e => v (h.inject e))).1
  intro q
  rw [m.slots,List.mem_map]
  constructor
  · intro b
    obtain ⟨z,rfl⟩ := lift_list h (wholly b)
    exact ⟨z,(slot p len h).mp b,rfl⟩
  rintro ⟨t,u,rfl⟩
  exact (slot p len h).mpr u

#print axioms Insertion.Pilot.regroup
end
end Insertion.Pilot
