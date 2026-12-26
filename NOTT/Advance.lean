import NOTT.Modes
set_option backward.isDefEq.respectTransparency false

/- Every actual next letter has some valid successor mode. No probabilistic
   statement is used except the single-child restriction in mode 7. -/
namespace Insertion.Tree
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option maxRecDepth 8000

variable {c : Nat → Nat} {K n r z : Nat}

theorem advance (s : NoTwo c K) (l : n<K) (h : Valid c K n r) :
    ∃ r', r' ∈ moves (word c n) r (c n) ∧ Valid c K (n+1) r' := by
  cases h with
  | zero req =>
    by_cases f : Future c K (n+1) (·=0)
    · exact ⟨0,by simp [moves]; split <;> simp, .zero f⟩
    have a : c n=0 := Classical.byContradiction (fun v => f (rest req v))
    refine ⟨3,by simp [moves,a],.done ?_⟩
    intro i j k
    have v : c i ≠ 0 := fun p => f ⟨i,j,k,p⟩
    omega
  | done rem =>
    have tail : Remaining c K (n+1) 1 := fun i j => rem i (by omega)
    by_cases e : word c n ++ [c n]=[0,0,1]
    · obtain ⟨rfl,st⟩ := recognizes e
      by_cases f : Future c K 3 (·=1)
      · exact ⟨1,by simp [moves,e],.one (by decide) st tail f⟩
      have a : Alone c K := ⟨st,only_min tail f⟩
      exact ⟨7,by simp [moves,e],.seven (by decide) a (s a)⟩
    exact ⟨3,by simp [moves,e],.done tail⟩
  | one lo st rem req =>
    by_cases a : c n=1
    · by_cases b : n=3
      · subst n
        by_cases f : Future c K 4 (·=1)
        · exact ⟨4,by simp [moves,a],.four (by decide) st rem a f⟩
        have p : PairStart c K := ⟨st,a,only_min (fun i j => rem i (by omega)) f⟩
        by_cases g : Future c K 4 Side
        · exact ⟨6,by simp [moves,a],.six (by decide) p g⟩
        refine ⟨5,by simp [moves,a],.five (by decide) p ?_⟩
        intro i j k
        have v := p.2.2 i j k
        have w : ¬Side (c i) := fun u => g ⟨i,j,k,u⟩
        unfold Side at w
        omega
      exact ⟨3,by simp [moves,a,b],.done (fun i j => rem i (by omega))⟩
    exact ⟨1,by simp [moves,a],.one (by omega) st rem (rest req a)⟩
  | two lo st seen =>
    obtain ⟨i,j,k,u⟩ := seen
    exact ⟨2,by simp [moves],.two (by omega) st ⟨i,j,by omega,u⟩⟩
  | four lo st rem f req =>
    by_cases a : c n=1
    · exact ⟨3,by simp [moves,a],.done (fun i j => rem i (by omega))⟩
    exact ⟨4,by simp [moves,a],.four (by omega) st rem f (rest req a)⟩
  | five lo st rem => exact ⟨5,by simp [moves],.five (by omega) st rem⟩
  | six lo st req =>
    by_cases a : Side (c n)
    · exact ⟨2,by unfold Side at a; simp [moves,a],
        .two (by omega) st ⟨n,lo,by omega,a⟩⟩
    exact ⟨6,by unfold Side at a; simp [moves,a],
      .six (by omega) st (rest req a)⟩
  | seven lo st rem => exact ⟨7,by simp [moves],.seven (by omega) st rem⟩

def Coherent (c : Nat → Nat) (K : Nat) :=
  Small c ∧ ∀ n, n<K → Closed c n (fun i => (c n).testBit i=true)

theorem successor (w : Coherent c K) (s : NoTwo c K) (l : n<K) (h : Valid c K n r) :
    ∃ r', (word c (n+1),r') ∈ children (word c n) r ∧ Valid c K (n+1) r' := by
  obtain ⟨r',m,u⟩ := advance s l h
  have e := (ideals_exact w.1).mpr (show Good c n (c n) from ⟨w.1 n,w.2 n l⟩)
  refine ⟨r',List.mem_flatMap.mpr ⟨c n,List.mem_filter.mpr ⟨e,h.allow (by omega) l⟩,
    List.mem_map.mpr ⟨r',m,rfl⟩⟩,u⟩

#print axioms Insertion.Tree.successor
end Insertion.Tree
