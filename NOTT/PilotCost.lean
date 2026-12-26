import NOTT.PilotLift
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

def index (s : S) := ([0,1,2] : List J).filter (fun i => decide (mask s &&& (2^i.val)=2^i.val))
theorem ix (s : S) : (index s).Nodup ∧ (index s).length=depth s := by
  cases s <;> decide +kernel

def reached (x : Key R D) (q : List α) := fun j => x.has j ∨ j ∈ q

include p len h
theorem size (w : Rank.Roster A) (x : Key R D) :
    card A x.has=depth (code g x) := by
  let s := code g x
  let q := (index s).map (pt g)
  have d : q.Nodup := by
    apply List.Pairwise.map (R:=fun i j => i≠j)
    · exact fun _ _ u e => u (inj p len e)
    exact (ix s).1
  have e : x.has=(fun i => i ∈ q) := by
    funext i;apply propext
    by_cases t : D i
    · obtain ⟨j,rfl⟩ := name h t
      rw [show q=(index s).map (pt g) from rfl,in_map p len,index,List.mem_filter,
        decide_eq_true_eq]
      have b : j ∈ ([0,1,2] : List J) := by simpa using tiny j
      rw [and_iff_right b]
      exact h.member x _ j.isLt
    constructor
    · intro a;exact False.elim (t (x.named _ a))
    intro a;obtain ⟨j,_,rfl⟩ := List.mem_map.mp a
    exact False.elim (t (h.named _ j.isLt))
  rw [e,count_mem w d]
  unfold q;rw [List.length_map];exact (ix s).2

omit p len h in
theorem grow_size (w : Rank.Roster A) (x : Key R D) {q : List α} (d : q.Nodup)
    (f : ∀ i ∈ q, ¬x.has i) : card A (reached x q)=card A x.has+q.length := by
  induction q with
  | nil => rw [show reached x []=x.has by funext i;simp [reached]];rfl
  | cons a q ih =>
    obtain ⟨n,b⟩ := List.nodup_cons.mp d
    have u := f a (by simp)
    have e : drop (reached x (a::q)) a=reached x q := by
      funext i;by_cases v : i=a
      · subst i;simp [reached,drop,u,n]
      simp [reached,drop,v]
    have t := card_drop w (show reached x (a::q) a from Or.inr (by simp))
    rw [e,ih b (fun i z => f i (by simp [z]))] at t
    rw [List.length_cons];omega

omit p len h in
theorem when_new (H : α → Prop) (i j : α) :
    (¬Ideals.Sub (fun a => a=j) H ∧ Ideals.Sub (fun a => a=j) (fun a => H a ∨ a=i)) ↔
      (¬H i ∧ i=j) := by
  rw [singleton,singleton]
  by_cases u : i=j
  · subst i;simp
  simp [u,Ne.symm u]

omit h in
theorem edge (A : List α) (i : J) (H : α → Prop) (e : ¬H (pt g i)) :
    (rate R A g).edge H (pt g i) =
      (if i=2 then V else U)*(↑(card A H)+1) + (if i=1 ∧ ¬H (g 0) then P else 0) := by
  obtain ⟨_,a,b,c,d⟩ := rounding
  have t : ∀ j : J, pt g i=pt g j ↔ i=j := fun _ => ⟨inj p len,congrArg _⟩
  have s : pt g i=g 0 ↔ i=0 := t 0
  have l : pt g i=g 1 ↔ i=1 := t 1
  have z : pt g i=g 2 ↔ i=2 := t 2
  simp only [rate,fields,Rate.rates,Rate.axpy,Rate.trivialCost,coord,Feature.cost,
    Trace.time,precedes,when_new,e,not_false_eq_true,true_and,a,b,c,d,s,l,z]
  rcases tiny i with rfl|rfl|rfl <;> by_cases f : H (g 0) <;> simp [f]

theorem charge_eq (w : Rank.Roster A) (x : Key R D) (q : List J)
    (d : (q.map (pt g)).Nodup) (f : ∀ i ∈ q.map (pt g), ¬x.has i) :
    (rate R A g).charge x.has (q.map (pt g))=scoreOf (code g x) q := by
  induction q with
  | nil => rfl
  | cons i q ih =>
    rw [List.map_cons] at d f ⊢
    obtain ⟨n,b⟩ := List.nodup_cons.mp d
    have u : ∀ j ∈ q.map (pt g), ¬x.has j := fun j s => f j (by simp [s])
    let H := reached x (q.map (pt g))
    have v : ¬H (pt g i) := fun z => n (z.resolve_left (f _ (by simp)))
    have r : card A H=depth (code g x)+q.length := by
      rw [show H=reached x (q.map (pt g)) from rfl,grow_size w x b u,size p len h w,List.length_map]
    have t : H (g 0) ↔ mask (code g x) &&& 1=1 ∨ (0:J) ∈ q := by
      change x.has (g 0) ∨ pt g 0 ∈ q.map (pt g) ↔ _
      rw [in_map p len,h.member x 0 (by decide)];rfl
    rw [Rate.charge,ih b u,scoreOf]
    change _ + (rate R A g).edge H (pt g i) = _
    rw [edge p len A i H v,r,Int.natCast_add,Int.add_assoc (scoreOf _ _) (_ * _)]
    simp only [t,not_or,ne_eq]

#print axioms Insertion.Pilot.charge_eq
end
end Insertion.Pilot
