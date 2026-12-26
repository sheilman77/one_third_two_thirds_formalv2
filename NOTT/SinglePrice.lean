module

public import NOTT.Atom
public import NOTT.Offer
public import NOTT.Single

@[expose] public section

/- The original 358 single-interval rows applied to an actual uniformly
   enumerated extension space, in exactly the price format for the pairs. -/
namespace Insertion.Rank.One
open Finite
set_option autoImplicit false
set_option maxHeartbeats 3000000

def singlePrice (r : NOTT.Row) : Offer := ⟨r.A,r.U,NOTT.E,r.C,0,r.B,[],0⟩

theorem signed_price (r : NOTT.Row) {v : Int} (h : v ≠ 0) :
    NOTT.cost r (collapse v) = (singlePrice r).price v := by
  by_cases p : 0 < v
  · simp only [NOTT.cost,collapse,if_pos p,if_neg (show ¬ v-1<0 by omega),
        singlePrice,Offer.price,Offer.bonus,show v-1+1=v by omega]
    omega
  · simp only [NOTT.cost,collapse,if_neg p,if_pos (show v<0 by omega),
      singlePrice,Offer.price,Offer.adjust]
    ipoly

theorem raw (r : NOTT.Row) (s : Int) (n : Nat) :
    sum (fun j => NOTT.cost r (s+j)) n = NOTT.total r s n := by
  induction n with
  | zero => rfl
  | succ n h => rw [sum,h,NOTT.total]

theorem all_single {α : Type} {R : α → α → Prop} {L : List (α → Int)}
    {N : Int} {x y : α} (ord : Strict R) (ls : Enumerates R (N+1) L) (ne : x ≠ y)
    {r : NOTT.Row} {o : Int} (h : (r,o) ∈ NOTT.entries) :
    r.M * max (W R L x) (W R L y) ≤
      tally L (fun f => (singlePrice r).price (V x y f)) := by
  have t := one_interval ord ls ne (NOTT.cost r) r.M (fun s n => by
    rw [raw];exact NOTT.all_rows r o h s n)
  have k : tally L (fun f => (singlePrice r).price (V x y f)) =
      tally L (fun f => NOTT.cost r (collapse (V x y f))) := by
    apply equal
    intro f hf
    have p := (ls.exactList f).mp hf
    have a : f x ≠ f y := fun g => ne (p.unique g)
    exact (signed_price r (show V x y f ≠ 0 by unfold V;omega)).symm
  rw [k]
  by_cases q : W R L x ≤ W R L y
  · rw [Int.max_eq_right q]
    exact t.2
  · rw [Int.max_eq_left (by omega)]
    exact t.1

#print axioms Insertion.Rank.One.all_single
end Insertion.Rank.One
