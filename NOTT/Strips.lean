import NOTT.Mesh

/- Small partitions may be attached to a previously proved tail.
   This allows the kernel to release temporary arithmetic expressions
   between proofs of strips. -/
namespace Insertion.Mesh
set_option autoImplicit false

variable {r : Rates} {p : Primitive} {q : Order} {a b c u v w : Nat}

theorem joinX (f : Claim r p q a b c 0 v w) (g : Claim r p q (a+u) b c u v w) :
    Claim r p q a b c u v w := by
  apply splitX 1
  · intro i hi
    simpa [show i=0 by omega,step] using f
  · simpa [step] using g

theorem joinY (f : Claim r p q a b c u 0 w) (g : Claim r p q a (b+v) c u v w) :
    Claim r p q a b c u v w := by
  apply splitY 1
  · intro i hi
    simpa [show i=0 by omega,step] using f
  · simpa [step] using g

theorem joinZ (f : Claim r p q a b c u v 0) (g : Claim r p q a b (c+w) u v w) :
    Claim r p q a b c u v w := by
  apply splitZ 1
  · intro i hi
    simpa [show i=0 by omega,step] using f
  · simpa [step] using g

theorem chunkX (n : Nat) (s : Plan)
    (f : ((List.range n).all fun i => audit r p q s (step a u i) b c 0 v w) = true)
    (g : Claim r p q (step a u n) b c u v w) : Claim r p q a b c u v w :=
  splitX n (fun i h => sound (List.all_eq_true.mp f i (List.mem_range.mpr h))) g

theorem chunkY (n : Nat) (s : Plan)
    (f : ((List.range n).all fun i => audit r p q s a (step b v i) c u 0 w) = true)
    (g : Claim r p q a (step b v n) c u v w) : Claim r p q a b c u v w :=
  splitY n (fun i h => sound (List.all_eq_true.mp f i (List.mem_range.mpr h))) g

theorem chunkZ (n : Nat) (s : Plan)
    (f : ((List.range n).all fun i => audit r p q s a b (step c w i) u v 0) = true)
    (g : Claim r p q a b (step c w n) u v w) : Claim r p q a b c u v w :=
  splitZ n (fun i h => sound (List.all_eq_true.mp f i (List.mem_range.mpr h))) g

#print axioms Insertion.Mesh.chunkX
end Insertion.Mesh
