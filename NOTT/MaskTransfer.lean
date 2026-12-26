import NOTT.MaskSlots
import NOTT.TableReject
set_option backward.isDefEq.respectTransparency false

/- Finite sign evidence refers only to the predecessor word, mode and
   integer charges. The ambient poset does not occur in this interface. -/
namespace Insertion.Tree
open Rank Ideals Classical
open Ranked (Profile)
noncomputable section
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 15000000
variable {α : Type} {R : α → α → Prop} {A : List α} {L : List (α → Int)}
variable {K n i j r : Nat} {g : Nat → α} {x y : α}

open Trace (Key Model Rate)
open Finite
variable {u v : Quota R g n} {z : Nat}

open Transfer Score.Check

structure Matches {β : Type} (d : List Nat) (h : Charges) (w t : Nat → Nat → Int)
    (N : Net β) (enc : Nat → β) (s : State β) : Prop where
  keys : ∀ y, y ∈ N.keys ↔ ∃ x ∈ ideals d, enc x=y
  nodup : N.keys.Nodup
  injective : ∀ x ∈ ideals d, ∀ y ∈ ideals d, enc x=enc y → x=y
  last : enc (2^d.length-1)=N.last
  incl : ∀ x ∈ ideals d, ∀ y ∈ ideals d, N.le (enc x) (enc y) ↔ y &&& x=x
  price : ∀ x ∈ ideals d, h.price x=N.price (enc x)
  entry : ∀ x ∈ ideals d, ∀ y ∈ ideals d,
    (if x=y then 0 else w x y)=N.ways (enc x) (enc y) ∧
    (if x=y then 0 else w x y*h.price x + t x y)=N.pay (enc x) (enc y)
  initial : ∀ y ∈ ideals d, s.count (enc y)=w 0 y ∧
    s.cost (enc y)=w 0 y*h.root + t 0 y + h.bonus y*w 0 y

def Cleared (d : List Nat) (r : Nat) (h : Charges) : Prop :=
  ∃ (β : Type) (N : Net β) (enc : Nat → β) (s : State β) (w t : Nat → Nat → Int),
    SlotTable d h w t ∧ Matches d h w t N enc s ∧ N.Graded ∧ 0 ≤ s.cost N.last ∧
    ∀ z ∈ ideals d, allowed r z=true →
      Witness N (enc z) (N.step (enc z) s)

variable {β : Type} {N : Net β} {enc : Nat → β} {s : State β}
variable {h : Charges} {w t : Nat → Nat → Int} {rate : Rate α}
variable (p : Profile R K L g) (b : n≤K) (m : Model R A (named g n))
  (a : Agrees h rate R g n) (table : SlotTable (word (digit R g) n) h w t)
  (f : Matches (word (digit R g) n) h w t N enc s)

include p b a table f
theorem match_net :
    Transport (m.net rate) N (fun x => enc (code x)) := by
  have c := tables p b m a table
  constructor
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp _ m.distinct
    intro x y ne eq
    exact ne (exact_code.mp (f.injective _ (represented x) _ (represented y) eq))
  · exact f.nodup
  · intro i
    rw [List.mem_map,f.keys]
    constructor
    · rintro ⟨x,_,rfl⟩
      exact ⟨_,represented x,rfl⟩
    rintro ⟨z,k,rfl⟩
    obtain ⟨x,rfl⟩ := all_codes p b k
    exact ⟨x,m.complete x,rfl⟩
  · change enc (code (Trace.full m.ideal))=N.last
    rw [terminal_code]
    simpa only [word_length] using f.last
  · exact fun x y => exact_order.trans (f.incl _ (represented x) _ (represented y)).symm
  · intro x y
    rw [←(f.entry _ (represented x) _ (represented y)).1]
    simp only [Model.net,exact_code,(c x y).1]
  · intro x y
    rw [←(f.entry _ (represented x) _ (represented y)).2]
    change (if x=y then 0 else m.pay rate x y)=_
    rw [Model.pay,plus _ (fun _ => rate.price x.has) (rate.charge x.has),const]
    change (if x=y then 0 else m.ways x y*rate.price x.has + m.total rate x y)=_
    simp only [exact_code,(c x y).1,(c x y).2,a.price]
  exact fun x => (a.price x).trans (f.price _ (represented x))

theorem match_start :
    Model.withFirst rate [] (m.state rate [])=liftState (fun x => enc (code x)) s := by
  let z : Quota R g n := Trace.empty R (named g n)
  have e : code z=0 := empty_code _ _ _
  have c := tables p b m a table z
  rw [e] at c
  apply Transfer.ext
  · intro y
    exact (c y).1.trans (f.initial _ (represented y)).1.symm
  intro y
  have eq : tally (m.spans z y) (rate.score (named g n)) =
      tally (m.spans z y) (fun q => rate.root + rate.charge z.has q) := by
    apply equal
    intro q v
    have m1 := rate.append (Trace.wholly ((m.slots _ _ _).mp v)) []
    have v0 : Trace.seen (named g n) []=z.has := by funext i;simp [Trace.seen,z,Trace.empty]
    rw [List.append_nil,v0,Rate.score] at m1
    exact m1
  change tally (m.spans z y) (rate.score (named g n))+
      rate.bonus [] y.has*m.ways z y=s.cost (enc (code y))
  rw [eq,plus _ (fun _ => rate.root) (rate.charge z.has),const,Rate.bonus,if_pos rfl,
    (f.initial _ (represented y)).2]
  change m.ways z y*rate.root + m.total rate z y + rate.first y.has*m.ways z y=_
  rw [(c y).1,(c y).2,a.root,a.bonus]

omit table f in
theorem sign_pass (m : Model R A (named g n))
    (v : Cleared (word (digit R g) n) r h) :
    m.Pass (fun x => allowed r (code x) = true) rate := by
  obtain ⟨β,N,enc,s,w,t,T,M,g1,base,check⟩ := v
  exact Score.Check.table m rate _ (match_net p b m a T M) g1 s
    (match_start p b m a T M) base (fun y u => check _ (represented y) u)

#print axioms Insertion.Tree.sign_pass
end
end Insertion.Tree
