import NOTT.Earn
import NOTT.Finite

/- Enumerate every fiber by two slot indices and an orientation. -/
namespace Insertion.Rank
open Point Placement Finite
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000

variable {α : Type} {R : Point α → Point α → Prop}
variable {e : α → Int} {N a b : Int} {z : Point α}
variable {f : Point α → Int} {forced : Bool}

def slots (X : Window R old N e z) :=
  (List.range (length X)).map (fun i : Nat => X.lo+(i:Int))

def two (e : α → Int) (forced : Bool) (a b : Int) :=
  (if a ≤ b then [pack e a b true] else []) ++
  (if forced=false ∧ b ≤ a then [pack e a b false] else [])

def family (X : Window R old N e x) (Y : Window R old N e y) (forced : Bool) :=
  (slots X).flatMap (fun a => (slots Y).flatMap (two e forced a))

theorem mem_slots {X : Window R old N e z} : a ∈ slots X ↔ X.allows a := by
  have g := length_eq X
  simp only [slots,List.mem_map,List.mem_range,Window.allows]
  constructor
  · rintro ⟨i,h,p⟩
    omega
  · intro q
    exact ⟨(a-X.lo).toNat,by omega,by omega⟩

theorem nodup_slots (X : Window R old N e z) : (slots X).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp _ (List.nodup_range (n:=length X))
  intro i j h
  change i ≠ j at h
  change X.lo+(i:Int) ≠ X.lo+(j:Int)
  omega

theorem mem_two : f ∈ two e forced a b ↔
    ∃ o, align a b o ∧ (forced=true → o=true) ∧ pack e a b o=f := by
  simp only [two,List.mem_append]
  constructor
  · intro u
    rcases u with h|h
    · split at h
      · rename_i q
        exact ⟨true,q,fun _ => rfl, (List.mem_singleton.mp h).symm⟩
      · contradiction
    · split at h
      · rename_i q
        exact ⟨false,q.2,fun v => by simp [q.1] at v,(List.mem_singleton.mp h).symm⟩
      · contradiction
  · rintro ⟨o,h,p,rfl⟩
    cases o
    · right
      have v : forced = false := by cases forced <;> simp_all
      rw [if_pos ⟨v,h⟩]
      simp
    · left
      rw [if_pos (show a ≤ b from h)]
      simp

theorem two_nodup (e : α → Int) (forced : Bool) (a b : Int) :
    (two e forced a b).Nodup := by
  have ne : pack e a b true ≠ pack e a b false := by
    intro h
    have t : a = a+1 := congrFun h x
    omega
  unfold two
  split <;> split <;> simp [ne]

theorem two_unique {c d : Int} (h : f ∈ two e forced a b) (k : f ∈ two e forced c d) :
    a = c ∧ b = d := by
  obtain ⟨o,t,_,rfl⟩ := mem_two.mp h
  obtain ⟨w,u,_,v⟩ := mem_two.mp k
  obtain ⟨_,p,q,_⟩ := pack_inj t u v.symm
  exact ⟨p,q⟩

variable (X : Window R old N e x) (Y : Window R old N e y)

theorem distinct (forced : Bool) : (family X Y forced).Nodup := by
  apply distinct_flat (nodup_slots X)
  · intro a _
    apply distinct_flat (nodup_slots Y)
    · exact fun b _ => two_nodup _ _ _ _
    · exact fun _ _ _ _ _ p q => (two_unique p q).2
  · intro i _ j _ u p q
    obtain ⟨_,_,v⟩ := List.mem_flatMap.mp p
    obtain ⟨_,_,t⟩ := List.mem_flatMap.mp q
    exact (two_unique v t).1

theorem member (ord : Strict R) (ext : Listing (restrict R old) N e)
    (mode : forced=true ↔ R x y) (yx : ¬R y x) :
    f ∈ family X Y forced ↔ Listing R (N+2) f ∧ erase f = e := by
  simp only [family,List.mem_flatMap,mem_slots,mem_two]
  constructor
  · rintro ⟨a,u,b,v,o,h,p,rfl⟩
    obtain ⟨ha,xa,ax⟩ := X.legal.mp u
    obtain ⟨hb,yb,by'⟩ := Y.legal.mp v
    exact ⟨pack_listing ord ext ⟨h,fun t => p (mode.mpr t),fun t => False.elim (yx t),
      ha,hb,xa,ax,yb,by'⟩,erase_pack h e⟩
  · rintro ⟨g,k⟩
    obtain ⟨_,a,b,o,h,l⟩ := decompose g
    rw [k] at h l
    obtain ⟨t,v,_,ha,hb,xa,ax,yb,by'⟩ := h
    exact ⟨a,X.legal.mpr ⟨ha,xa,ax⟩,b,Y.legal.mpr ⟨hb,yb,by'⟩,o,
      t,fun j => v (mode.mp j),l⟩

theorem range_sum (n : Nat) (g : Int → Int) :
    tally (List.range n) (fun i => g ↑i) = sum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [List.range_succ,append,ih,sum,cons,nil,Int.add_zero]

theorem slots_sum (Z : Window R old N e z) (g : Int → Int) :
    tally (slots Z) g = sum (fun j => g (Z.lo+j)) (length Z) := by
  unfold slots
  rw [mapped]
  exact range_sum _ (fun j => g (Z.lo+j))

theorem over_family (forced : Bool) (f : (Point α → Int) → Int) (g : Int → Int → Int)
    (h : ∀ a b, X.allows a → Y.allows b →
      tally (two e forced a b) f = g (a-X.lo) (b-X.lo)) :
    tally (family X Y forced) f =
    cells (length X) (length Y) (Y.lo-X.lo) g := by
  unfold family
  rw [flat,slots_sum]
  apply sum_eq_on
  intro i hi
  rw [flat,slots_sum]
  apply sum_eq_on
  intro j hj
  have p := length_eq X
  have q := length_eq Y
  rw [h _ _ (by unfold Window.allows; omega) (by unfold Window.allows; omega),
      show X.lo+↑i-X.lo=↑i by omega, show Y.lo+↑j-X.lo=Y.lo-X.lo+↑j by omega]

#print axioms Insertion.Rank.member

theorem incomparable (ord : Strict R) (xy : ¬R x y) (yx : ¬R y x)
    {r : Input} (hr : Valid r) {price : Int → Int} (k : r.value = both price) :
    0 ≤ tally (family X Y false) (earn R N r.fees price) := by
  have h := conditional hr k (positive X) (positive Y) (Y.lo-X.lo)
  unfold Placement.all at h
  rw [over_family X Y false _
      (fun u v => combine u v (payment r.fees price (length X) (Y.lo-X.lo) u v))]
  · exact h
  intro a b ha hb
  simp only [two,true_and,append,combine]
  simp only [show (a-X.lo ≤ b-X.lo) = (a ≤ b) by apply propext; omega,
    show (b-X.lo ≤ a-X.lo) = (b ≤ a) by apply propext; omega]
  split
  · rename_i v
    have t := earned ord xy yx X Y ha hb (show align a b true from v) r.fees price
    split
    · rename_i u
      have s := earned ord xy yx X Y ha hb (show align a b false from u) r.fees price
      simp only [cons,nil,t,s,Int.add_zero]
    · simp only [cons,nil,t,Int.add_zero]
  · split
    · rename_i u
      have s := earned ord xy yx X Y ha hb (show align a b false from u) r.fees price
      simp only [cons,nil,s,Int.add_zero]
    · simp only [nil]

theorem comparable (ord : Strict R) (xy : R x y)
    {r : Input} (hr : OrderedValid r) {price : Int → Int} (k : r.value = ordered price)
    (f : r.fees = onlyMass r.fees.my r.fees.mx) :
    0 ≤ tally (family X Y true) (earn R N r.fees price) := by
  have s := X.lower.mono Y.lower (fun _ t => ord.trans t xy)
  have t := X.upper.mono Y.upper (fun _ v => ord.trans xy v)
  have w := length_eq X
  have u := length_eq Y
  have h := ordered_conditional hr k f (positive X) (positive Y) (s:=Y.lo-X.lo)
    (by omega) (by omega)
  unfold kept at h
  rw [over_family X Y true _
    (fun a b => if a ≤ b then orderedPay r.fees price (Y.lo-X.lo) a b else 0)]
  · exact h
  intro a b ha hb
  simp only [two,Bool.true_eq_false,false_and,if_false,List.append_nil,
    show (a-X.lo ≤ b-X.lo) = (a ≤ b) by apply propext; omega]
  split
  · rename_i v
    rw [cons,nil,Int.add_zero,cmp_earned ord xy X Y ha hb v _ _ f]
  · rfl

#print axioms Insertion.Rank.incomparable
#print axioms Insertion.Rank.comparable
end Insertion.Rank
