import NOTT.PilotKeys

/- A local target for the remaining computation. The free slot from
   one ideal to another is independent of every exterior label. -/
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
def SlotCheck (m : Model R A D) (g : Nat → α) :=
  ∀ x y, x ≠ y →
    m.ways x y=ways (code g x) (code g y) ∧
    tally (m.spans x y) ((rate R A g).charge x.has)=
      (increments (code g x) (code g y)).sum

theorem rateRoot (R : α → α → Prop) (A : List α) (g : Nat → α) :
    (rate R A g).root=C ∧ ∀ H, (rate R A g).first H=0 := by
  simp only [rate,fields,Rate.rates,Rate.axpy,Rate.trivialCost,coord,Feature.cost,
    Trace.time,precedes,Int.mul_zero,Int.zero_add,rounding.1]
  simp

theorem singleton (x : α) (H : α → Prop) :
    Ideals.Sub (fun i => i=x) H ↔ H x :=
  ⟨fun e => e _ rfl,by rintro e i rfl;exact e⟩

theorem price (h : Shape R D g) (A : List α) (x : Key R D) :
    (rate R A g).price x.has=charge (code g x) := by
  obtain ⟨_,a,b,c,_⟩ := rounding
  simp only [rate,fields,Rate.rates,Rate.axpy,Rate.trivialCost,coord,Feature.cost,
    Trace.time,precedes,Int.mul_zero,Int.zero_add,Int.add_zero,a,b,c,singleton,
    h.member x 0 (by decide),h.member x 1 (by decide),h.member x 2 (by decide)]
  cases code g x <;> simp [cell,mask,charge,U,V]

theorem matching (m : Model R A D) (p : Profile R K L g) (k : 3≤K)
    (h : Shape R D g) (s : SlotCheck m g) :
    Transport (m.net (rate R A g)) M (code g) where
  once := by
    apply List.Pairwise.map (R:=fun x y => x ≠ y)
    · exact fun _ _ n e => n (h.inject e)
    exact m.distinct
  unique := by change [S.nil,.a,.b,.ab,.bc,.abc].Nodup;decide
  covers := by
    intro i
    constructor
    · intro _;change i ∈ [S.nil,.a,.b,.ab,.bc,.abc];cases i <;> decide
    intro _
    obtain ⟨x,e⟩ := h.onto p k i
    exact List.mem_map.mpr ⟨x,m.complete _,e⟩
  final := h.last m.ideal
  order := h.order
  ways := by
    intro x y
    change (if x=y then 0 else m.ways x y)=ways _ _
    by_cases e : x=y
    · subst y;rw [if_pos rfl];cases code g x <;> rfl
    rw [if_neg e];exact (s _ _ e).1
  price := price h A
  pay := by
    intro x y
    change (if x=y then 0 else m.pay (rate R A g) x y)=fee _ _
    by_cases e : x=y
    · subst y;rw [if_pos rfl];cases code g x <;> decide +kernel
    rw [if_neg e,Model.pay,plus _ (fun _ => (rate R A g).price x.has)
      ((rate R A g).charge x.has),const,(s x y e).2,price h A,Int.add_comm]
    change _ + m.ways x y*_ = _
    rw [(s x y e).1];rfl

theorem initial_match (m : Model R A D) (h : Shape R D g) (s : SlotCheck m g) :
    Model.withFirst (rate R A g) [] (m.state (rate R A g) []) =
      liftState (code g) initial := by
  let r := rate R A g
  let z := Trace.empty R D
  have z0 : code g z=S.nil := by simp [code,z,Trace.empty]
  have e : ∀ y, m.ways z y=initCount (code g y) ∧
      tally (m.spans z y) (r.charge z.has)=(increments S.nil (code g y)).sum := by
    intro y
    by_cases b : z=y
    · subst y;rw [z0,Model.ways,m.diag];simp [initCount,Finite.cons,Finite.nil,Rate.charge,increments]
    obtain ⟨t,k⟩ := s _ _ b
    rw [z0] at t k
    have v : code g y ≠ S.nil := by
      intro a
      exact b (h.inject (z0.trans a.symm))
    rw [t,k]
    refine ⟨?_,rfl⟩
    generalize code g y = j at *
    cases j <;> first | rfl | contradiction
  apply Transfer.ext
  · intro y;exact (e y).1
  intro y
  have t : tally (m.spans z y) (r.score D)=
      tally (m.spans z y) (fun q => C+r.charge z.has q) := by
    apply equal;intro q v
    have p := r.append (wholly ((m.slots _ _ _).mp v)) []
    have v0 : seen D []=z.has := by funext i;simp [seen,z,Trace.empty]
    rw [List.append_nil,v0,Rate.score] at p
    rw [p,(show r.root=C from (rateRoot R A g).1)]
  change tally (m.spans z y) (r.score D)+r.bonus [] y.has*m.ways z y=
    C*initCount (code g y)+(increments S.nil (code g y)).sum
  have b : r.bonus [] y.has=0 := by rw [Rate.bonus,if_pos rfl];exact (rateRoot _ _ _).2 _
  rw [t,b,Int.zero_mul,Int.add_zero,plus _ (fun _ => C) (r.charge z.has),const,(e y).2,
    Int.mul_comm,←(e y).1];rfl

theorem close (m : Model R A D) (p : Profile R A.length L g) (n : 3≤A.length)
    (h : Shape R D g) (s : SlotCheck m g) : False :=
  excludes m p n h.named (code g) (h.only m) (matching m p n h s) (initial_match m h s)

#print axioms Insertion.Pilot.close
end
end Insertion.Pilot
