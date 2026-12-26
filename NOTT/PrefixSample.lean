import NOTT.PrefixPay
import NOTT.Overlap

/- Flatten the full product of the extensions and the prefix lengths
   into the exact matrix used by the displacement argument. -/
namespace Insertion.Prefix
open Rank Rank.One Finite
set_option autoImplicit false
set_option maxHeartbeats 9000000
set_option maxRecDepth 30000

variable {α : Type} {R : α → α → Prop} {K : Nat} {L : List (α → Int)}
variable {a b : α} {i : Nat} {m : Int} {Q : (α → Prop) → α → Int}

open Ledger Ledger.Overlap

theorem indexed {β : Type} (z : β) (xs : List β) (w : β → Int) :
    tally (List.range xs.length) (fun i => w (xs.getD i z)) = tally xs w := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [List.length_cons,List.range_succ_eq_map,cons,cons,List.getD_cons_zero,mapped]
    simp only [List.getD_cons_succ,ih]

theorem total_range (f : Nat → Int) (n : Nat) :
    Ledger.total f n=tally (List.range (n+1)) f := by
  induction n with
  | zero => simp [Ledger.total,List.range_succ,cons,nil]
  | succ n ih => rw [Ledger.total,ih,List.range_succ (n:=n+1),append,cons,nil,Int.add_zero]

def table (L : List (α → Int)) (K : Nat) :=
  L.flatMap (fun f => (List.range K).map (Prod.mk f))

def row (L : List (α → Int)) (K r : Nat) :=
  (table L K).getD r (fun _ => 0,0)

theorem length (L : List (α → Int)) (K : Nat) : (table L K).length=L.length*K := by
  induction L with
  | nil => simp [table]
  | cons f L ih =>
    unfold table at *
    rw [List.flatMap_cons,List.length_append,ih,List.length_map,List.length_range,
      List.length_cons,Nat.add_mul,Nat.one_mul,Nat.add_comm]

theorem sample (h : 0 < L.length*K) {r : Nat} (v : r ≤ L.length*K-1) :
    (row L K r).1 ∈ L ∧ (row L K r).2 < K := by
  have t : r < (table L K).length := by rw [length];omega
  rw [row,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem t,Option.getD_some]
  have p := List.getElem_mem t
  generalize (table L K)[r] = x at p ⊢
  rw [table,List.mem_flatMap] at p
  obtain ⟨f,e,j⟩ := p
  obtain ⟨k,u,w⟩ := List.mem_map.mp j
  rw [←w]
  exact ⟨e,List.mem_range.mp u⟩

theorem integrate (h : 0 < L.length*K) (w : (α → Int) → Nat → Int) :
    Ledger.total (fun r => w (row L K r).1 (row L K r).2) (L.length*K-1) = count L K w := by
  rw [total_range,show L.length*K-1+1=(table L K).length by rw [length];omega]
  have q := indexed ((fun _ => 0,0) : (α → Int) × Nat) (table L K) (fun v => w v.1 v.2)
  unfold row
  rw [q,table,flat]
  apply equal
  intro f _
  rw [mapped]

def ideal (z : Data) (g : Nat → α) (a : α) := ∃ j, j ≤ z.last ∧ g (z.last-j)=a

def observe (L : List (α → Int)) (K : Nat) (z : Data) (g : Nat → α)
    (Q : (α → Prop) → α → Int) : Matrix where
  endRow := L.length*K-1
  copies := ↑L.length
  present := fun r j => decide ((row L K r).1 (g (z.last-j)) ≤ ↑(row L K r).2)
  prob := fun r j => Q (cut (row L K r).1 (row L K r).2) (g (z.last-j))
  joint := fun r j => Q (fun x => ideal z g x ∧ cut (row L K r).1 (row L K r).2 x) (g (z.last-j))

#print axioms Insertion.Prefix.integrate
end Insertion.Prefix
