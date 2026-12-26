import NOTT.TraceRank
import NOTT.TraceMatrix
import NOTT.Certificate

/- Bridge the path model to the genuine uniform measure by a bijection
   on each fiber of the exterior ordering. -/
namespace Insertion.Trace
open Ideals Rank Finite Transfer Classical
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 28000
variable {α : Type} {R : α → α → Prop} {A : List α}
variable {D : α → Prop} {a b : α} {p t q E : List α}

variable {x y z : Key R D}

def word (R : α → α → Prop) (f : α → Int) :=
  if h : ∃ p, All R p ∧ pos p=f then choose h else []
def projection (R : α → α → Prop) (D : α → Prop) (f : α → Int) :=
  ext D (word R f)

theorem word_pos (h : All R p) : word R (pos p)=p := by
  have e : ∃ t, All R t ∧ pos t=pos p := ⟨p,h,rfl⟩
  rw [word,dif_pos e]
  exact pos_inj (distinct (choose_spec e).1.1) (distinct h.1) (choose_spec e).2

theorem recent (v : Well R E) (h : E.getLast?=some a) (o : Strict R) :
    ∀ i ∈ E, ¬R i a := by
  induction E with
  | nil => simp at h
  | cons j E ih =>
    obtain ⟨b,c⟩ := List.pairwise_cons.mp v
    cases E with
    | nil =>
      have t : j=a := by simpa using h
      subst j;simpa using o.irrefl a
    | cons i E =>
      have t : (i::E).getLast?=some a := by simpa using h
      have k : a ∈ i::E := List.mem_of_getLast? t
      intro l u
      rcases List.mem_cons.mp u with rfl|m
      · exact (b _ k).2
      exact ih c t _ m

namespace Model
variable (m : Model R A D)
variable {L : List (α → Int)}

theorem projection_all (s : All R p) :
    Outs R D (ext D p) ∧ (∀ i, i ∈ ext D p ↔ ¬D i) :=
  ⟨⟨List.Pairwise.filter _ s.1,fun _ h => (ext_iff.mp h).2⟩,
   fun i => by rw [ext_iff];simp [s.2 i]⟩

theorem entire (h : ∀ i, i ∈ E ↔ ¬D i) (v : Valid E (full m.ideal) p) : All R p := by
  refine ⟨v.well,?_⟩
  intro i;rw [view v,h];exact Classical.em _

theorem cover (s : All R p) : Valid (ext D p) (full m.ideal) p :=
  ⟨s.1,rfl,fun _ => ⟨And.left,fun h => ⟨h,s.2 _⟩⟩,fun _ h _ _ _ => h⟩

theorem actual (ls : Enumerates R (↑A.length) L) (r : Outs R D E)
    (s : ∀ i, i ∈ E ↔ ¬D i) (f : α → Int) :
    f ∈ (m.paths E (full m.ideal)).map pos ↔ f ∈ L ∧ projection R D f=E := by
  constructor
  · intro b
    obtain ⟨u,g,rfl⟩ := List.mem_map.mp b
    have t := (m.all_paths r).mp g
    have a := m.entire s t
    exact ⟨(ls.exactList _).mpr (listing m.order m.roster a),by
      rw [projection,word_pos a,t.out]⟩
  rintro ⟨v,k⟩
  obtain ⟨u,g,rfl⟩ := represent m.roster ((ls.exactList _).mp v)
  rw [projection,word_pos g] at k
  subst E
  exact List.mem_map.mpr ⟨u,(m.all_paths r).mpr (m.cover g),rfl⟩

def Permits (Q : Key R D → Prop) :=
  ∀ i, ¬D i → (∀ j, R j i → D j) → Q (m.need [i])

theorem fibers (ls : Enumerates R (↑A.length) L)
    (r : Rate α) (F : (α → Int) → Int) (cost : ∀ p, All R p → F (pos p)=r.finish D p)
    (Q : Key R D → Prop) (u : m.Permits Q)
    (proof : ∀ g, Q g → (m.net r).Safe g (m.first r g))
    (base : 0 ≤ (withFirst r [] (m.state r [])).cost (full m.ideal)) :
    Certificate.fibers L (projection R D) F := by
  intro f hf
  obtain ⟨p,v,rfl⟩ := represent m.roster ((ls.exactList _).mp hf)
  rw [projection,word_pos v]
  obtain ⟨e,t⟩ := projection_all (D:=D) v
  let E := ext D p
  refine ⟨(m.paths E (full m.ideal)).map pos,?_,m.actual ls e t,?_⟩
  · apply List.Pairwise.map (R:=fun a b : List α => a ≠ b ∧ a.Nodup ∧ b.Nodup)
    · intro a b h
      exact fun q => h.1 (pos_inj h.2.1 h.2.2 q)
    apply List.Pairwise.imp_of_mem _ (m.nodup e)
    intro a b ha hb n
    exact ⟨n,Trace.distinct ((m.all_paths e).mp ha).well,Trace.distinct ((m.all_paths e).mp hb).well⟩
  rw [mapped]
  have w : m.allowed Q E := by
    intro i h
    apply u i ((t i).mp (List.mem_of_getLast? h))
    intro j b
    exact Classical.byContradiction (fun a => recent e.1 h m.order _ ((t _).mpr a) b)
  have z := m.interleavings r Q proof base e w
  apply Int.le_trans z
  apply Finite.mono
  intro i hi
  rw [cost _ (m.entire t ((m.all_paths e).mp hi))]
  exact Int.le_refl _

#print axioms Insertion.Trace.Model.fibers
end Model
end
end Insertion.Trace
