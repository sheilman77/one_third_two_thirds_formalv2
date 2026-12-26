import NOTT.IdealEnum
import NOTT.Saturate

/- Keys of the transfer are exactly the named ideals. A word lists the
   latest entry first. The large enumeration here provides a semantic
   specification, independent of algorithms for generating paths. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

def Well (R : α → α → Prop) (p : List α) := p.Pairwise (fun i j => i ≠ j ∧ ¬R i j)

theorem distinct (v : Well R p) : p.Nodup :=
  List.Pairwise.imp (fun h => h.1) v

theorem count_mem (w : Roster A) (d : p.Nodup) :
    card A (fun i => i ∈ p)=p.length := by
  have h : tally A (fun i => if i ∈ p then 1 else 0) =
      tally A (fun i => tally p (fun j => if j=i then 1 else 0)) := by
    apply equal;intro i _;rw [pick d]
  rw [swap A p (fun i j => if j=i then 1 else 0)] at h
  have u : tally p (fun j => tally A (fun i => if j=i then 1 else 0)) =
      tally p (fun _ => 1) := by
    apply equal
    intro j _
    simp only [eq_comm (a:=j),pick w.unique,if_pos (w.covers j)]
  rw [u,const,Int.mul_one] at h
  have t := card_eq A (fun i => i ∈ p)
  have e : (↑(card A (fun i => i ∈ p)):Int) = ↑p.length := by
    apply t.trans;rw [←h];apply equal;intro i _
    by_cases e : i ∈ p <;> simp [e]
  omega

theorem size_mono {U V : α → Prop} (s : Ideals.Sub U V) (A : List α) :
    card A U ≤ card A V := by
  have z : (↑(card A U):Int) ≤ ↑(card A V) := by
    rw [card_eq,card_eq]
    apply Finite.mono
    intro i _
    split <;> split <;> first | omega | exact False.elim (by apply ‹¬ V i›;apply s;assumption)
  omega

def pool (A : List α) : Nat → List (List α)
  | 0 => [[]]
  | k+1 => [] :: A.flatMap (fun a => (pool A k).map (fun p => a::p))

theorem includes (w : Roster A) {k : Nat} (s : p.length ≤ k) : p ∈ pool A k := by
  induction k generalizing p with
  | zero =>
    have e : p=[] := List.length_eq_zero_iff.mp (by omega)
    simp [pool,e]
  | succ k ih =>
    cases p with
    | nil => simp [pool]
    | cons a p =>
      rw [pool]
      exact List.mem_cons.mpr (Or.inr (List.mem_flatMap.mpr
        ⟨a,w.covers a,List.mem_map.mpr ⟨p,ih (by simp at s;omega),rfl⟩⟩))

theorem lists (w : Roster A) (P : List α → Prop) (d : ∀ p, P p → p.Nodup) :
    ∃ L : List (List α), L.Nodup ∧ ∀ p, p ∈ L ↔ P p := by
  obtain ⟨ys,n,m⟩ := dedup (pool A A.length)
  obtain ⟨zs,l,_,e⟩ := Ideals.select ys P
  refine ⟨zs,l,?_⟩
  intro p
  rw [e,m]
  refine ⟨And.right,fun h => ⟨includes w ?_,h⟩⟩
  rw [←count_mem w (d _ h),←whole A]
  exact size_mono (fun _ _ => trivial) _

structure Key (R : α → α → Prop) (D : α → Prop) where
  has : α → Prop
  ideal : Below R has
  named : Ideals.Sub has D

def le (x y : Key R D) := Ideals.Sub x.has y.has
def empty (R : α → α → Prop) (D : α → Prop) : Key R D :=
  ⟨fun _ => False,fun _ _ h _ => h,fun _ h => False.elim h⟩
def full (d : Below R D) : Key R D := ⟨D,d,fun _ h => h⟩

theorem same {x y : Key R D} (s : ∀ i, x.has i ↔ y.has i) : x=y := by
  cases x;cases y
  simp only [Key.mk.injEq]
  exact funext (fun i => propext (s i))

theorem finite_keys (w : Roster A) (R : α → α → Prop) (D : α → Prop) :
    ∃ L : List (Key R D), L.Nodup ∧ ∀ x, x ∈ L := by
  let name := fun p : List α => fun i => i ∈ p
  let key := fun p => if h : Below R (name p) ∧ Ideals.Sub (name p) D then
    (⟨name p,h.1,h.2⟩ : Key R D) else empty R D
  obtain ⟨ys,l,v⟩ := dedup ((pool A A.length).map key)
  refine ⟨ys,l,?_⟩
  intro x
  let p := A.filter (fun i => decide (x.has i))
  have h : name p=x.has := by
    funext i;apply propext;simp [name,p,w.covers i]
  apply (v x).mpr
  refine List.mem_map.mpr ⟨p,includes w (List.length_filter_le _ _),?_⟩
  have z : Below R (name p) ∧ Ideals.Sub (name p) D := by rw [h];exact ⟨x.ideal,x.named⟩
  unfold key
  rw [dif_pos z]
  exact same (fun i => Iff.of_eq (congrFun h i))

theorem bridge {x y : Key R D} (o : Strict R) (w : Roster A) (h : le x y) (n : x ≠ y) :
    ∃ c, le x c ∧ card A c.has=card A x.has+1 ∧ le c y := by
  have r : ∃ a ∈ A, y.has a ∧ ¬ x.has a := by
    apply Classical.byContradiction
    intro z
    exact n (same (fun i => ⟨h i,fun u => Classical.byContradiction (fun a => z ⟨i,w.covers i,u,a⟩)⟩))
  have u : Strict (fun i j => R j i) :=
    ⟨o.irrefl,fun a b => o.trans b a⟩
  obtain ⟨i,_,⟨v,q⟩,t⟩ := pick_peak_list u _ _ r
  let V := fun j => x.has j ∨ j=i
  have k : Ideals.Sub V y.has := by
    rintro j (s|rfl)
    · exact h _ s
    exact v
  have b : Below R V := by
    rintro j l (s|rfl) e
    · exact Or.inl (x.ideal _ _ s e)
    by_cases z : x.has j
    · exact Or.inl z
    exact False.elim (t j (w.covers _) ⟨y.ideal _ _ v e,z⟩ e)
  refine ⟨⟨V,b,fun j s => y.named j (k j s)⟩,fun j s => Or.inl s,?_,k⟩
  have a : drop V i=x.has := by
    funext j;apply propext
    exact ⟨fun z => z.1.resolve_right z.2,fun z => ⟨Or.inl z,fun e => q (e ▸ z)⟩⟩
  have p := card_drop w (show V i from Or.inr rfl)
  rw [a] at p;exact p.symm

#print axioms Insertion.Trace.bridge
end
end Insertion.Trace
