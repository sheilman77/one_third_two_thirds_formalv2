import NOTT.ReplayBase
set_option backward.isDefEq.respectTransparency false
namespace Insertion.Rows.Replay
open Rank Rank.One Finite Ideals Tree Certificate
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k n z : Nat} {D h : Int}

instance (d : List Nat) (z : Nat) : Decidable (Absent d z) :=
  decidable_of_iff (∀ i, i<d.length → 3≤i → d.getD i 0≠z)
    ⟨fun a i b c => a i c b,fun a i b c => a i c b⟩

instance (d : List Nat) : Decidable (NoSides d) := by unfold NoSides; infer_instance

instance (d : List Nat) (z : Nat) : Decidable (Seen d z) :=
  decidable_of_iff (∃ i ∈ List.range d.length, 3≤i ∧ d.getD i 0=z)
    (by
      constructor
      · rintro ⟨i,a,b,c⟩; exact ⟨i,b,List.mem_range.mp a,c⟩
      · rintro ⟨i,a,b,c⟩; exact ⟨i,List.mem_range.mpr b,a,c⟩)

instance (d : List Nat) (z : Nat) : Decidable (Second d z) :=
  decidable_of_iff (∃ j ∈ List.range d.length, d.getD j 0=z ∧
    (∀ k, k<d.length → 3≤k → d.getD k 0=z → k=j) ∧
    ∃ i ∈ List.range j, 3≤i ∧ Wing (d.getD i 0) ∧ d.getD i 0≠z)
    (by
      constructor
      · rintro ⟨j,a,b,c,i,l,u,p,q⟩
        exact ⟨i,j,u,List.mem_range.mp l,List.mem_range.mp a,p,q,b,fun k g f => c k f g⟩
      · rintro ⟨i,j,u,l,a,p,q,b,c⟩
        exact ⟨j,List.mem_range.mpr a,b,fun k g f => c k f g,i,List.mem_range.mpr l,u,p,q⟩)

instance (d : List Nat) (z : Nat) : Decidable (Demand d z) :=
  decidable_of_iff (Wing z ∧ (Absent d z ∨ Second d z))
    ⟨fun a => ⟨a.1,a.2⟩,fun a => ⟨a.side,a.reason⟩⟩

instance (d : List Nat) : Decidable (DeepNine d) :=
  decidable_of_iff (∃ t ∈ List.range 8, 3≤t ∧ (d.getD 8 0).testBit t=true)
    (by
      constructor
      · rintro ⟨i,a,b,c⟩; exact ⟨i,b,List.mem_range.mp a,c⟩
      · rintro ⟨i,a,b,c⟩; exact ⟨i,List.mem_range.mpr b,a,c⟩)

instance (d : List Nat) : Decidable (PartialNine d) :=
  decidable_of_iff ((d.getD 8 0).testBit 2=true ∧
    (∀ i, i<9 → 5≤i → ¬Wing (d.getD i 0)))
    ⟨fun q => ⟨q.1,fun i a b => q.2 i b a⟩,fun q => ⟨q.last,fun i a b => q.avoids i b a⟩⟩

instance (d : List Nat) : Decidable (ExactNine d) :=
  letI : Decidable (d.getD 4 0=5 ∧
    (∀ i, i<9 → 5≤i → (d.getD i 0).testBit 1=true ∧ (d.getD i 0).testBit 2=true) ∧
    (∀ i, i<9 → 5≤i → (d.getD i 0).testBit 3=true) ∧
    (d.getD 8 0).testBit 3=true ∧ (d.getD 8 0).testBit 4=true) := by infer_instance
  decidable_of_iff (d.getD 3 0=3 ∧ d.getD 4 0=5 ∧
    (∀ i, i<9 → 5≤i → (d.getD i 0).testBit 1=true ∧ (d.getD i 0).testBit 2=true) ∧
    (∀ i, i<9 → 5≤i → (d.getD i 0).testBit 3=true) ∧
    (d.getD 8 0).testBit 3=true ∧ (d.getD 8 0).testBit 4=true)
    (by
      constructor
      · rintro ⟨a,b,c,e,f⟩
        exact ⟨a,b,fun i l u => c i u l,fun i l u => e i u l,f⟩
      · rintro ⟨a,b,c,e,f⟩
        exact ⟨a,b,fun i l u => c i u l,fun i l u => e i u l,f⟩)

def nine (d : List Nat) : Nat → Option {m : Int // NineBound d m}
  | 9442 => if a : NoSides d then some ⟨_,.bare a⟩ else none
  | 9245 => if a : NoSides d ∧ DeepNine d then some ⟨_,.deep a.1 a.2⟩ else none
  | 8985 => if a : NoSides d ∧ DenseWord d then some ⟨_,.dense a.1 a.2⟩ else none
  | 10238 => if a : ¬Wing (d.getD 8 0) then some ⟨_,.ordinary a⟩ else none
  | 9970 => if a : PartialNine d then some ⟨_,.middle a⟩ else none
  | 9530 => if a : ExactNine d then some ⟨_,.precise a⟩ else none
  | _ => none

def sides (d : List Nat) (r : Nat) : List Nat → Option (Voucher d r)
  | [28,i,j,t] =>
    if a : r=7 ∧ Demand d t ∧ i≤j ∧ j<d.length ∧ 3≤i then
      some (tag12 (SideRule.span a.1 a.2.1 a.2.2.1 a.2.2.2.1 a.2.2.2.2))
    else none
  | [29,z] =>
    if a : r=7 ∧ NoSides d ∧ z∈ideals d ∧
        z.testBit 0=true ∧ z.testBit 1=true ∧ z.testBit 2=true then
      some (tag12 (SideRule.triple a.1 a.2.1 a.2.2.1 a.2.2.2.1 a.2.2.2.2.1 a.2.2.2.2.2))
    else none
  | [30,z] =>
    if a : r=7 ∧ z∈ideals d ∧ Seen d 3 ∧ Absent d 5 ∧ z.testBit 0=true ∧ z.testBit 2=true then
      some (tag12 (SideRule.pair (k:=2) (n:=3) a.1 a.2.1 (Or.inr rfl) (Or.inr rfl)
        (Or.inl rfl) a.2.2.1 a.2.2.2.1 (by decide) a.2.2.2.2.1 a.2.2.2.2.2))
    else none
  | [31] =>
    if a : r=7 ∧ NoSides d ∧ 3∈ideals d ∧ 5∈ideals d then
      some (tag12 (SideRule.both a.1 a.2.1 a.2.2.1 a.2.2.2))
    else none
  | [32,i,e,x,u,z] => do
    let m ← nine d u
    if a : r=7 ∧ d.length=9 ∧ Demand d z ∧ 3≤i ∧ i<d.length ∧ (0:Int)<↑e ∧
        (↑e:Int)*(m.val-Ranked.outside (d.length-1-i))≤1000000*(↑x:Int) then
      some (tag13 (CloseRule.upper (D:=↑e) (h:=↑x) a.1 a.2.1 a.2.2.1 m.property
        a.2.2.2.1 a.2.2.2.2.1 a.2.2.2.2.2.1 a.2.2.2.2.2.2))
    else none
  | _ => none

#eval (nine [0,0,1,3,5,15,15,15,31] 9530).isSome
#eval (sides [0,0,1,3,5,15,15,15,31] 7 [32,8,100,953,9530,5]).isSome
#print axioms Insertion.Rows.Replay.sides
end Insertion.Rows.Replay
