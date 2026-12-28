module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R00052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,0,1,15],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005664213429,[],[[400634991054800000,0,1,2],[46445682269000000,0,2,3],[21265080969030000,7,0,1],[17013425849290000,7,1,2],[12215937289810000000,1,4],[480881698634000000000,5,2,4],[11328426860000000,1,0],[11328426860000000,1,1],[11328426860000000,1,2],[11328426860000000,1,3]]⟩

noncomputable def catalog : SiteCache.Index := (.node 6 ⟨6,3398029400107,0,15074674503808,[(4,-2327939608),(2,-1476892689950)],[6,7,15,31]⟩ (.node 3 ⟨3,3398528058,0,1221028650641,[(2,5312369054148),(1,-2327939608)],[3,7,11,15,31]⟩ (.node 1 ⟨1,2234558254,0,1215239928739,[(0,2656184527074)],[1,3,5,7,9,11,13,15,31]⟩ (.node 0 ⟨0,2658419085328,0,6527608982887,[],[0,1,2,3,4,5,6,7,9,11,13,15,31]⟩ .empty .empty) (.node 2 ⟨2,2659583055132,0,9189582231863,[(0,-1163969804)],[2,3,6,7,11,15,31]⟩ .empty .empty)) (.node 5 ⟨5,740680903229,0,4442983703806,[(4,5312369054148),(1,2529457220598)],[5,7,13,15,31]⟩ (.node 4 ⟨4,3396865430303,0,12411537285028,[(0,3267903565573)],[4,5,6,7,13,15,31]⟩ .empty .empty) .empty)) (.node 13 ⟨10,739548060543,0,4438452333062,[(9,1791010875623),(5,3398528058)],[13,15,31]⟩ (.node 9 ⟨8,1101715568,0,747384577991,[(1,466722508062)],[9,11,13,15,31]⟩ (.node 7 ⟨7,741844873033,0,4449936395512,[(6,7968553581222),(5,-3491909412),(3,-2215339034925)],[7,15,31]⟩ .empty .empty) (.node 11 ⟨9,2265685372,0,752040457207,[(9,-3491909412),(3,467855350748)],[11,15,31]⟩ .empty .empty)) (.node 31 ⟨12,0,0,0,[(15,3703560151735)],[31]⟩ (.node 15 ⟨11,740712030347,0,4444272182082,[(13,-4655879216),(11,-2953785379900),(7,4531370744)],[15,31]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,31],13,31,-8003486969626,#[],[1,2,3,4,5,6,7,9,11,13,15],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,256),(3,4),(9,4),(11,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,0,1,15],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R00052
