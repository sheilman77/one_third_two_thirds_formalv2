import NOTT.ReplayBase
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

open Delay Ledger.Geometry

instance (t d m j b h c : Int) : Decidable (Cap t d m j b h c) :=
  decidable_of_iff (0<d ∧ 0≤c ∧ 100*b≤18*d ∧
      0≤test t d m j h c 1 0 ∧ 0≤test t d m j h c d b)
    ⟨fun q => ⟨q.1,q.2.1,q.2.2.1,q.2.2.2.1,q.2.2.2.2⟩,
     fun q => ⟨q.den,q.slope,q.small,q.base,q.tip⟩⟩

instance (j : Nat) (D m : Int) (u v : Nat) : Decidable (Threshold j D m u v) := by
  unfold Threshold; infer_instance

instance (n i : Nat) (D h : Int) : Decidable (LateTest n i D h) :=
  decidable_of_iff (0<D ∧ ∀ j, j<23 → n≤j → ∃ p ∈ thresholds,
    Threshold j (1000000*D) 0 p.1 p.2 ∧
      Cap (Delay.limit (↑j) (↑p.2)) (1000000*D) 0 0 0 (1000000*h+D*splitSpan n i j) 0)
  (by
    constructor
    · intro q
      refine ⟨q.1,?_⟩
      intro j a b
      obtain ⟨⟨u,v⟩,_,t,p⟩ := q.2 j (by omega) a
      exact ⟨u,v,t,p⟩
    · intro q
      refine ⟨q.1,?_⟩
      intro j a b
      obtain ⟨u,v,t,p⟩ := q.2 j b (by omega)
      exact ⟨(u,v),t.1,t,p⟩)

instance (d : List Nat) : Decidable (StrongChild d) :=
  decidable_of_iff (d.length=9 ∧ ∀ i, i<9 → 2≤i → (d.getD i 0).testBit 0=true)
    ⟨fun q => ⟨q.1,fun i a b => q.2 i b a⟩,fun q => ⟨q.1,fun i a b => q.2 i b a⟩⟩

set_option synthInstance.maxSize 4096
instance (d : List Nat) (r : Nat) : Decidable (SixShape d r) :=
  letI : Decidable (7≤d.length ∧ d.length≤11 ∧
    (∀ i, i<d.length → 2≤i → (d.getD i 0).testBit 0=true) ∧
    (d.getD (d.length-1) 0).testBit 1=true ∧
    (d.length=11 → ∀ i, i<11 → 4≤i → (d.getD i 0).testBit 1=true) ∧
    (omissions d).Nodup) := by infer_instance
  decidable_of_iff (r=6 ∧ 7≤d.length ∧ d.length≤11 ∧
    (∀ i, i<d.length → 2≤i → (d.getD i 0).testBit 0=true) ∧
    (d.getD (d.length-1) 0).testBit 1=true ∧
    (d.length=11 → ∀ i, i<11 → 4≤i → (d.getD i 0).testBit 1=true) ∧
    (omissions d).Nodup)
  (by
    constructor
    · rintro ⟨a,b,c,e,f,g,h⟩
      exact ⟨a,b,c,fun i l u => e i u l,f,fun w i l u => g w i u l,h⟩
    · rintro ⟨a,b,c,e,f,g,h⟩
      exact ⟨a,b,c,fun i l u => e i u l,f,fun w i l u => g w i u l,h⟩)

def lateRows (d : List Nat) (r : Nat) : List Nat → Option (Voucher d r)
  | [24,i,e,x] =>
    if a : r=0 ∧ i<d.length ∧ LateTest d.length i (↑e) (↑x) then
      some (tag5 (LateRule.ext a.1 a.2.1 a.2.2))
    else none
  | [25,i,e,x] =>
    if a : Children r ∧ 7≤d.length ∧ d.length≤9 ∧ 1≤i ∧ i<d.length ∧ (0:Int)<↑e ∧
        (↑e:Int)*(childHeight d.length-Ranked.outside (d.length-1-i))≤1000000*(↑x:Int) then
      some (tag7 (ChildRule.out (D:=↑e) (h:=↑x)
        a.1 a.2.1 a.2.2.1 a.2.2.2.1 a.2.2.2.2.1 a.2.2.2.2.2.1 a.2.2.2.2.2.2))
    else none
  | [26,i,e,x] =>
    if a : Children r ∧ StrongChild d ∧ 1≤i ∧ i<d.length ∧ (0:Int)<↑e ∧
        (↑e:Int)*(8850000-Ranked.outside (d.length-1-i))≤1000000*(↑x:Int) then
      some (tag8 (SharpRule.upper (D:=↑e) (h:=↑x)
        a.1 a.2.1 a.2.2.1 a.2.2.2.1 a.2.2.2.2.1 a.2.2.2.2.2))
    else none
  | [27,x] =>
    if a : SixShape d r ∧ sixBase d.length≤1000*(↑x:Int) then
      some (tag10 (SixRule.delay (h:=↑x) a.1 a.2))
    else none
  | _ => none

#eval (lateRows [0,0,1,1,5,7,7] 0 [24,1,1,100]).isSome
#print axioms Insertion.Rows.Replay.lateRows
end Insertion.Rows.Replay
