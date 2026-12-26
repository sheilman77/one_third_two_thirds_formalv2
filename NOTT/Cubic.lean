import NOTT.Frames

/- The four tests at t=0 are the first four Newton coefficients.
   Every nonnegative integer is covered. -/
namespace Insertion.Mesh
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 6000000

def Lin (f : Nat → Int) := ∃ a b : Int, ∀ i : Nat, f i = a+b*↑i
def Quad (f : Nat → Int) := ∃ a b c : Int, ∀ i : Nat, f i = a+↑i*(b+c*↑i)
def Cubic (f : Nat → Int) := ∃ a b c d : Int, ∀ i : Nat, f i = a+↑i*(b+↑i*(c+d*↑i))

variable {f g : Nat → Int}

theorem Lin.constant (k : Int) : Lin (fun _ => k) :=
  ⟨k,0,by intro i; simp⟩

theorem Lin.add (u : Lin f) (v : Lin g) : Lin (fun i => f i + g i) := by
  obtain ⟨a,b,h⟩ := u
  obtain ⟨c,d,k⟩ := v
  refine ⟨a+c,b+d,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Lin.scale (z : Int) (u : Lin f) : Lin (fun i => z*f i) := by
  obtain ⟨a,b,h⟩ := u
  refine ⟨z*a,z*b,?_⟩
  intro i
  simp only [h]
  ipoly

theorem Lin.quad (u : Lin f) : Quad f := by
  obtain ⟨a,b,h⟩ := u
  refine ⟨a,b,0,?_⟩
  intro i
  simp only [h]
  ipoly

theorem Lin.mul (u : Lin f) (v : Lin g) : Quad (fun i => f i * g i) := by
  obtain ⟨a,b,h⟩ := u
  obtain ⟨c,d,k⟩ := v
  refine ⟨a*c,a*d+b*c,b*d,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Quad.add (u : Quad f) (v : Quad g) : Quad (fun i => f i + g i) := by
  obtain ⟨a,b,c,h⟩ := u
  obtain ⟨d,e,j,k⟩ := v
  refine ⟨a+d,b+e,c+j,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Quad.sub (u : Quad f) (v : Quad g) : Quad (fun i => f i - g i) := by
  obtain ⟨a,b,c,h⟩ := u
  obtain ⟨d,e,j,k⟩ := v
  refine ⟨a-d,b-e,c-j,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Quad.cubic (u : Quad f) : Cubic f := by
  obtain ⟨a,b,c,h⟩ := u
  refine ⟨a,b,c,0,?_⟩
  intro i
  simp only [h]
  ipoly

theorem Lin.byQuad (u : Lin f) (v : Quad g) : Cubic (fun i => f i*g i) := by
  obtain ⟨a,b,h⟩ := u
  obtain ⟨c,d,e,k⟩ := v
  refine ⟨a*c,a*d+b*c,a*e+b*d,b*e,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Cubic.add (u : Cubic f) (v : Cubic g) : Cubic (fun i => f i + g i) := by
  obtain ⟨a,b,c,d,h⟩ := u
  obtain ⟨e,j,t,p,k⟩ := v
  refine ⟨a+e,b+j,c+t,d+p,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Cubic.sub (u : Cubic f) (v : Cubic g) : Cubic (fun i => f i - g i) := by
  obtain ⟨a,b,c,d,h⟩ := u
  obtain ⟨e,j,t,p,k⟩ := v
  refine ⟨a-e,b-j,c-t,d-p,?_⟩
  intro i
  simp only [h,k]
  ipoly

theorem Cubic.scale (z : Int) (u : Cubic f) : Cubic (fun i => z*f i) := by
  obtain ⟨a,b,c,d,h⟩ := u
  refine ⟨z*a,z*b,z*c,z*d,?_⟩
  intro i
  simp only [h]
  ipoly

def diff (f : Nat → Int) (t : Nat) := f (t+1)-f t

theorem Cubic.fourth (h : Cubic f) (t : Nat) :
    diff (diff (diff (diff f))) t = 0 := by
  obtain ⟨a,b,c,d,v⟩ := h
  simp only [diff,v,Int.natCast_succ]
  ipoly

theorem unfold_nonneg (base : 0 ≤ f 0) (steps : ∀ i, 0 ≤ diff f i) : ∀ i, 0 ≤ f i := by
  intro i
  induction i with
  | zero => exact base
  | succ i ih => have e := steps i; unfold diff at e; omega

theorem newton (u : Cubic f) (h0 : 0 ≤ f 0) (h1 : 0 ≤ diff f 0)
    (h2 : 0 ≤ diff (diff f) 0) (h3 : 0 ≤ diff (diff (diff f)) 0) :
    ∀ i, 0 ≤ f i :=
  unfold_nonneg h0 (unfold_nonneg h1 (unfold_nonneg h2
    (unfold_nonneg h3 (fun t => by rw [u.fourth]; decide))))

def step (a u i : Nat) := a+u*i

theorem step_lin (a u : Nat) : Lin (fun i => ↑(step a u i)) := by
  exact ⟨↑a,↑u,by intro i; simp [step]⟩

abbrev Ready (k a u : Nat) := u = 0 ∨ k ≤ a

theorem side_cubic (p : Side) {a u : Nat} (h : Ready p.cut a u) :
    Cubic (fun i => (p.get (step a u i)).val) := by
  cases h with
  | inl e =>
    subst u
    simp only [step,Nat.zero_mul,Nat.add_zero]
    exact (Lin.constant _).quad.cubic
  | inr e =>
    have r : ∀ i, (p.get (step a u i)).val = p.poly ↑(step a u i) :=
      fun i => Side.tail (Nat.le_trans e (Nat.le_add_right _ _))
    simp only [r,Side.poly]
    have l := step_lin a u
    have m : Lin (fun i => (↑(step a u i):Int)*p.a.val) := by
      simp only [Int.mul_comm _ p.a.val]
      exact l.scale _
    exact (Lin.constant _).quad.cubic.add
      (l.byQuad ((Lin.constant _).quad.add (l.mul ((Lin.constant _).add m))))

theorem dst_quad (s : Bool) (a u : Nat) :
    Quad (fun i => tri2 (signed s (step a u i))) := by
  simp only [← apply_dst]
  cases s
  · simp only [dst,Bool.false_eq_true,if_false]
    exact (Lin.constant _).quad
  · simp only [dst,if_true,tri,Int.natCast_mul,Int.natCast_add]
    exact (step_lin _ _).mul ((step_lin _ _).add (Lin.constant _))

theorem cap_tail {m n o k : Int} (hm : k ≤ m) (hk : 0 ≤ k) :
    cap2 m n o k = n*(2*k*m-k*(k-1))+2*o*k := by
  unfold cap2 tri2 pos
  rw [Int.max_eq_left (by omega : 0 ≤ m),Int.max_eq_left (by omega : 0 ≤ m-k),
    Int.min_eq_right (by omega : k ≤ m+1)]
  ipoly

theorem cap_cubic {a u k : Nat} (b v c w : Nat) (z : Int)
    (h : z = 0 ∨ Ready k a u) :
    Cubic (fun i => 3*z*cap2 ↑(step a u i) ↑(step b v i) ↑(step c w i) ↑k) := by
  rcases h with e | (e | e)
  · subst z
    simp only [Int.mul_zero,Int.zero_mul]
    exact (Lin.constant _).quad.cubic
  · subst u
    simp only [step,Nat.zero_mul,Nat.add_zero,cap2]
    apply Cubic.scale
    exact (((step_lin b v).mul (Lin.constant _)).add
      (((step_lin c w).scale 2).mul (Lin.constant _))).cubic
  · have g : ∀ i, (↑k:Int) ≤ ↑(step a u i) := by intro i; unfold step; omega
    simp only [cap_tail (g _) (Int.ofNat_nonneg _)]
    apply Cubic.scale
    have v1 : Lin (fun i => 2*↑k*(↑(step a u i):Int)-↑k*(↑k-1)) := by
      simp only [Int.sub_eq_add_neg]
      exact ((step_lin a u).scale _).add (Lin.constant _)
    exact (((step_lin b v).mul v1).add
      (((step_lin c w).scale 2).mul (Lin.constant _))).cubic

#print axioms Insertion.Mesh.newton
end Insertion.Mesh
