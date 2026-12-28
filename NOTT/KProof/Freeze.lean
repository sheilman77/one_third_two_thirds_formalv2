module

public import NOTT.KProof.Sparse

@[expose] public section

namespace NOTTKernel.Sparse
open Insertion.Gate
set_option autoImplicit false
set_option maxHeartbeats 4000000

deriving instance BEq, ReflBEq, LawfulBEq for Site

def same (a b : Image) : Bool :=
  a.keys == b.keys && a.size == b.size && a.last == b.last &&
  a.root == b.root && a.gates == b.gates && a.sites.toList == b.sites.toList && a.merge == b.merge && a.index.blank && b.index.blank

def matchGraph (wire : List Int) (b : Image) : Bool :=
  match build wire with
  | some a => same a b
  | none => false

theorem graph_ok {wire : List Int} {b : Image} (h : matchGraph wire b = true) :
    build wire = some b := by
  unfold matchGraph at h
  cases he : build wire with
  | none => simp_all
  | some a =>
    rw [he] at h
    cases a
    cases b
    simp only [same, Bool.and_eq_true, beq_iff_eq, Array.toList_inj,SiteCache.Index.blank_iff] at h
    rcases h with ⟨⟨⟨⟨⟨⟨⟨⟨rfl,rfl⟩,rfl⟩,rfl⟩,rfl⟩,rfl⟩,rfl⟩,rfl⟩,rfl⟩
    rfl

def header (v : Image) (qs : List Choice) : Bool :=
  v.validRest && 0 ≤ (read v (start v) v.last).2 && qs.map Choice.gate == v.gates

theorem accept {wire : List Int} {v : Image} {qs : List Choice}
    (graph : build wire = some v)
    (head : header v qs = true)
    (runs : qs.all (runOne v (start v)) = true) :
    checkWire wire qs = true := by
  rw [← check_eq, check, graph]
  exact Bool.and_eq_true_iff.mpr ⟨head, runs⟩

theorem both {v : Image} {left right : List Choice}
    (a : left.all (runOne v (start v)) = true)
    (b : right.all (runOne v (start v)) = true) :
    (left ++ right).all (runOne v (start v)) = true := by
  rw [List.all_append, a, b]
  <;> rfl
#print axioms accept
end NOTTKernel.Sparse
