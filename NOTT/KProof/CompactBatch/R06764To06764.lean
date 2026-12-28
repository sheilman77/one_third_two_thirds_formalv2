module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,1,15,63],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010700453141,[],[[152852205631850000,2,2,3],[34714779436820000,7,3,4],[19937203305990000000,1,6],[1479286249245000000000,5,4,6],[15286361630000000,1,0],[15286361630000000,1,1],[15286361630000000,1,2],[15286361630000000,1,3],[15286361630000000,1,4],[15286361630000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 17 ⟨8,4854862412590,0,24040897140648,[(1,-1022753618058)],[17,19,21,23,27,31,63,127]⟩ (.node 5 ⟨4,1284912854761,0,6945112899809,[(1,6117145497600)],[5,7,15,21,23,31,47,63,127]⟩ (.node 2 ⟨2,2001363511413,0,12151508982402,[(0,1528636163)],[2,3,7,11,15,19,23,27,31,47,63,127]⟩ (.node 1 ⟨1,4343485603561,0,16120831146209,[(0,-2340593455985)],[1,3,5,7,11,15,17,19,21,23,27,31,47,63,127]⟩ (.node 0 ⟨0,2002892147576,0,11439644234239,[],[0,1,2,3,5,7,11,15,17,19,21,23,27,31,47,63,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,4341956967398,0,19173289350357,[(2,-4681186911970),(1,3057272326)],[3,7,11,15,19,23,27,31,47,63,127]⟩ .empty .empty)) (.node 11 ⟨6,3063158657288,0,15837870548607,[(3,3836394930330)],[11,15,27,31,47,63,127]⟩ (.node 7 ⟨5,1283384218598,0,6938998355157,[(5,4585908489),(3,9175718246400)],[7,15,23,31,47,63,127]⟩ .empty .empty) (.node 15 ⟨7,4585908488,0,545006804607,[(11,12234290995200),(7,5115193240440)],[15,31,47,63,127]⟩ .empty .empty))) (.node 31 ⟨13,515962717517,0,4126173103973,[(27,15292863744000),(23,6393991550550),(15,-2556884045145)],[31,63,127]⟩ (.node 23 ⟨11,1794761027627,0,11798962964633,[(21,6114544652),(19,12234290995200),(7,-2045507236116)],[23,31,63,127]⟩ (.node 21 ⟨10,1796289663790,0,11806606145448,[(17,9175718246400),(5,-1534130427087)],[21,23,31,63,127]⟩ (.node 19 ⟨9,4853333776427,0,27091826708633,[(17,4585908489),(3,-1534130427087)],[19,23,27,31,63,127]⟩ .empty .empty) .empty) (.node 27 ⟨12,3574535466317,0,22477609596773,[(19,5115193240440),(11,-2045507236116)],[27,31,63,127]⟩ .empty .empty)) (.node 63 ⟨15,514434081354,0,4115472650832,[(47,-3068260854174),(31,9171816978)],[63,127]⟩ (.node 47 ⟨14,3057272325,0,535834987629,[(15,7643180815)],[47,63,127]⟩ .empty .empty) (.node 127 ⟨16,0,0,0,[(63,3601038569478)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,17,19,21,23,27,31,47,63,127],17,127,-13523689757930,#[],[1,2,3,5,7,11,15,17,19,21,23,27,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(2,2),(5,16),(7,16),(15,4),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,1,15,63],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06764
