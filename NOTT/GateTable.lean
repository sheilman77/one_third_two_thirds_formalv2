import NOTT.GraphLink
set_option backward.isDefEq.respectTransparency false
/- The mutable-looking loop is a pure fold. Locations are distinct,
   writes preserve earlier entries, and every incoming source has
   index smaller than its destination in the mask order. -/
namespace Insertion.Rows.Graph
open Finite Ideals Tree Transfer Score.Check Replay
open Insertion.Gate (Image Table)
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 16000000
variable {d : List Nat} {r i j k x y z : Nat} {h : Charges} {v : Image}

theorem below (x y : Nat) : Gate.below x y=true ↔ sub x y := by simp [Gate.below,sub]

namespace Link
variable (p : Link d r h v)
include p
theorem key (m : x∈ideals d) : x∈v.keys := p.keys.symm ▸ m

theorem location (m : x∈ideals d) (n : y∈ideals d) (e : v.loc x=v.loc y) : x=y := by
  have a := p.id x (p.key m)
  rw [e,p.id y (p.key n)] at a
  exact (Option.some.inj a).symm

theorem in_cone (m : z∈ideals d) : x ∈ v.cone z ↔ x∈ideals d ∧ sub z x := by
  rw [p.cone _ (p.key m),List.mem_filter,p.keys,below]

theorem ordered (m : z∈ideals d) : (v.cone z).Pairwise (· < ·) := by
  rw [p.cone _ (p.key m)]
  exact p.order.filter _

theorem put_read (m : x∈ideals d) (t : Table) (s : t.size=v.size) (b : Gate.Pair) :
    v.get (t.setIfInBounds (v.loc x) b) x=b := by
  have a := p.size _ (p.key m)
  have k : v.loc x<t.size := s.symm ▸ a
  simp [Image.get,Array.setIfInBounds,k]

theorem put_keep (m : x∈ideals d) (n : y∈ideals d) (e : x≠y)
    (t : Table) (b : Gate.Pair) :
    v.get (t.setIfInBounds (v.loc x) b) y=v.get t y := by
  have a : v.loc x≠v.loc y := fun u => e (p.location m n u)
  unfold Image.get Array.setIfInBounds
  split
  · simp [Array.getElem?_set,a,Ne.symm a]
  rfl

theorem solve {fn : Gate.Rule} {T : Nat → Gate.Pair} (m : z ∈ ideals d)
    (off : ∀ y∈ideals d, ¬sub z y → T y=(0,0))
    (step : ∀ y∈ideals d, sub z y → ∀ t : Table,
      (∀ j∈ideals d, j<y → v.get t j=T j) → fn y t=T y)
    (n : x∈ideals d) : v.get (v.solve z fn) x=T x := by
  let put := fun (t : Table) (y : Nat) => t.setIfInBounds (v.loc y) (fn y t)
  have run : ∀ l : List Nat, l.Pairwise (· < ·) → (∀ j∈l, j∈v.cone z) →
      ∀ t : Table, t.size=v.size → (∀ j∈ideals d, j∉l → v.get t j=T j) →
      v.get (l.foldl put t) x=T x := by
    intro l
    induction l with
    | nil => exact fun _ _ t _ ok => ok x n (by simp)
    | cons y l ih =>
      intro order subl t sz ok
      obtain ⟨ge,sort⟩ := List.pairwise_cons.mp order
      obtain ⟨y1,y2⟩ := (p.in_cone m).mp (subl y (by simp))
      have w : fn y t=T y := by
        apply step y y1 y2 t
        intro j e u
        apply ok j e
        intro a
        rcases List.mem_cons.mp a with rfl|c
        · omega
        exact Nat.lt_asymm u (ge j c)
      rw [List.foldl_cons]
      apply ih sort (fun j c => subl j (List.mem_cons_of_mem _ c))
      · simp [put,sz]
      intro j e u
      by_cases a : y=j
      · subst j
        exact (p.put_read y1 t sz _).trans w
      exact (p.put_keep y1 e a t _).trans (ok j e (by simp [u,Ne.symm a]))
  apply run _ (p.ordered m) (fun _ a => a)
  · simp
  intro j u b
  rw [off j u (fun w => b ((p.in_cone m).mpr ⟨u,w⟩))]
  have f := p.size _ (p.key u)
  simp [Image.get,Array.getElem?_replicate,f]

end Link
#print axioms Insertion.Rows.Graph.Link.solve
end Insertion.Rows.Graph
