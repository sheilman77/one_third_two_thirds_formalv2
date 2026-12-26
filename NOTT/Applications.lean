import NOTT.GapResults
import NOTT.ComparableRows

namespace Insertion
open Finite Rank Rank.One Tables
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 24000

namespace Tables

variable {α : Type} {R : Point α → Point α → Prop} {N : Int}
variable {L : List (Point α → Int)} {p : Panel}
open Point

theorem ready (valid : ∀ q ∈ unordered, Valid q)
    (ord : Strict R) (ls : Enumerates R (N+2) L) (xy : ¬R x y) (yx : ¬R y x)
    (h : p ∈ panels) : 0 ≤ tally L (earn R N p.row.fees p.d.price) ∧ p.d.Standard=true := by
  have v := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp panels_ok p h)).2
  have k : p.row ∈ unordered := by
    rw [←panels_source];exact List.mem_map.mpr ⟨p,h,rfl⟩
  exact ⟨Offer.incomparable ord ls xy yx (valid _ k) v,(Offer.cert v).2.1⟩

theorem ordered_ready (ord : Strict R) (ls : Enumerates R (N+2) L)
    (xy : R x y) (h : p ∈ orderedPanels) :
    0 ≤ tally L (earn R N p.row.fees p.d.price) := by
  have v := (Bool.and_eq_true_iff.mp (List.all_eq_true.mp orderedPanels_ok p h)).2
  have k : p.row ∈ comparable := by
    rw [←orderedPanels_source];exact List.mem_map.mpr ⟨p,h,rfl⟩
  exact Offer.comparable ord ls xy (all_comparable k) v

theorem ordered_price (ord : Strict R) (ls : Enumerates R (N+2) L)
    (xy : R x y) (h : p ∈ orderedPanels) {c U : Int}
    (ed : p.d=⟨60000000000,U,0,0,0,[],[],1000⟩)
    (ef : p.row.fees=⟨c,c,0,0,0,0,0,0,0⟩) :
    U*(Pair.actual R N L).law.S ≤ 60000000000*(Pair.actual R N L).law.D+
      c*((Pair.actual R N L).mx+(Pair.actual R N L).my) := by
  have t := ordered_ready ord ls xy h
  rw [Pair.eq_sum R N L p.row.fees p.d,ed,ef] at t
  let a := Law.ofPair L x y
  have e : Offer.price ⟨60000000000,U,0,0,0,[],[],1000⟩ =
      (fun z => 60000000000*z-U) := by
    funext z
    simp [Offer.price,Offer.adjust,Offer.bonus]
  rw [e,minus _ (fun z => 60000000000*z) (fun _ => U),scale _ 60000000000, const,
    Int.mul_comm _ U] at t
  simp only [Int.zero_mul] at t
  simp only [Pair.actual,Law.S,Law.D,Int.mul_add]
  unfold id
  omega

structure Ordered (q : Pair) : Prop where
  first : 2666666*q.law.S ≤ 1000000*q.law.D+1000000*(q.mx+q.my)
  second : 3166666*q.law.S ≤ 1000000*q.law.D+1500000*(q.mx+q.my)
  third : 4000000*q.law.S ≤ 1000000*q.law.D+2500000*(q.mx+q.my)
  fourth : 4666666*q.law.S ≤ 1000000*q.law.D+3500000*(q.mx+q.my)

theorem ordered (ord : Strict R) (ls : Enumerates R (N+2) L) (xy : R x y) :
    Ordered (Pair.actual R N L) := by
  have h0 := ordered_price (p:=p065) (c:=60000000000) (U:=159999960000) ord ls xy
    (by simp only [orderedPanels,orderedPanels00,List.mem_append,List.mem_cons];left;trivial) rfl rfl
  have h1 := ordered_price (p:=p066) (c:=90000000000) (U:=189999960000) ord ls xy
    (by simp only [orderedPanels,orderedPanels00,List.mem_append,List.mem_cons];right;left;trivial) rfl rfl
  have h2 := ordered_price (p:=p067) (c:=150000000000) (U:=240000000000) ord ls xy
    (by simp only [orderedPanels,orderedPanels00,List.mem_append,List.mem_cons];right;right;left;trivial) rfl rfl
  have h3 := ordered_price (p:=p068) (c:=210000000000) (U:=279999960000) ord ls xy
    (by simp only [orderedPanels,orderedPanels00,List.mem_append,List.mem_cons];right;right;right;left;trivial) rfl rfl
  constructor <;> omega

end Tables

namespace Pair
variable {α : Type} {R : α → α → Prop} {N : Int} {L : List (α → Int)} {x y : α}

theorem paid (valid : ∀ q ∈ unordered, Valid q)
    (ord : Strict R) (ls : Enumerates R N L) (ne : x ≠ y)
    (xy : ¬R x y) (yx : ¬R y x) (s : (Law.ofPair L x y).Setup) :
    Paid (data R N L x y) := by
  let e := Rename.pair ne
  have w : Enumerates R (N-2+2) L := by rwa [Int.sub_add_cancel]
  have t : (Law.ofPair (e.lifts L) Point.x Point.y).Setup := by rw [e.distances];exact s
  rw [←named ord ls ne]
  intro p h r
  obtain ⟨q,m⟩ := ready valid (e.strict ord) (e.all w) (show ¬e.ren R Point.x Point.y from xy)
    (show ¬e.ren R Point.y Point.x from yx) h
  exact price_rule t m (.inr r) q

theorem comparable (ord : Strict R) (ls : Enumerates R N L) (xy : R x y) :
    Ordered (data R N L x y) := by
  have ne : x ≠ y := by intro v;subst y;exact ord.irrefl _ xy
  let e := Rename.pair ne
  have w : Enumerates R (N-2+2) L := by rwa [Int.sub_add_cancel]
  rw [←named ord ls ne]
  exact Tables.ordered (e.strict ord) (e.all w) xy

theorem wait_gap (ord : Strict R) (ls : Enumerates R N L) (xy : R x y) :
    max (W R L x) (W R L y) ≤ (Law.ofPair L x y).D := by
  have w : Enumerates R (N-1+1) L := by rwa [Int.sub_add_cancel]
  have u := mean_first ord w x
  rw [Int.sub_add_cancel] at u
  simp only [Law.ofPair,Law.D,mapped,id_eq,V]
  apply Int.max_le.mpr
  constructor
  · rw [u]
    apply mono
    intro f hf
    let X := window ord (ι:=id) ((ls.exactList _).mp hf) x
    have t := X.upper.bounds y xy
    rw [first,X.upper.eq]
    omega
  · apply mono
    intro f hf
    let Y := window ord (ι:=id) ((ls.exactList _).mp hf) y
    have t := Y.lower.bounds x xy
    rw [wait,Y.lower.eq]
    omega

#print axioms Insertion.Pair.comparable
#print axioms Insertion.Pair.paid
#print axioms Insertion.Pair.wait_gap
end Pair
end Insertion
