module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07637
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,7,1,63],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10093880588354,[],[[12474296528630000,7,3,4],[43762851735690000,7,4,5],[22015540994060000000,1,6],[2188142586784000000000,5,5,6],[134115126220000000,1,0],[134115126220000000,1,1],[134115126220000000,1,2],[134115126220000000,1,3],[134115126220000000,1,4],[134115126220000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 31 ⟨8,26823025243,0,201172689323,[(23,7854449028520),(15,21149963566090)],[31,63,127]⟩ (.node 5 ⟨4,5531068416567,0,29589926579245,[(1,26823025244)],[5,7,15,23,31,37,39,47,55,63,127]⟩ (.node 2 ⟨2,2268611662514,0,19802556317086,[(0,13411512622)],[2,3,7,15,23,31,35,39,47,55,63,127]⟩ (.node 1 ⟨1,5544479929189,0,29630161117111,[(0,-3262456754053)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,127]⟩ (.node 0 ⟨0,2282023175136,0,19829379342330,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,5531068416567,0,29589926579245,[(2,-6524913508106),(1,26823025244)],[3,7,15,23,31,35,39,47,55,63,127]⟩ .empty .empty)) (.node 15 ⟨6,4256815738461,0,25581128968631,[(7,6283559222816)],[15,31,47,63,127]⟩ (.node 7 ⟨5,5827705544165,0,30776475089637,[(5,-889911382794),(3,-889911382794)],[7,15,23,31,39,47,55,63,127]⟩ .empty .empty) (.node 23 ⟨7,1597712830947,0,9626511523547,[(7,16919970852872)],[23,31,55,63,127]⟩ .empty .empty))) (.node 47 ⟨13,4243404225840,0,29717241093502,[(39,7854449028520),(15,67057563105)],[47,63,127]⟩ (.node 37 ⟨11,5517656903946,0,35000291382222,[(33,40234537866),(5,40234537863)],[37,39,47,55,63,127]⟩ (.node 35 ⟨10,5517656903946,0,35000291382222,[(33,40234537866),(3,40234537863)],[35,39,47,55,63,127]⟩ (.node 33 ⟨9,5531068416568,0,35053937432710,[(1,26823025242)],[33,35,37,39,47,55,63,127]⟩ .empty .empty) .empty) (.node 39 ⟨12,5814294031544,0,36483477020212,[(37,-1186548510392),(35,-1186548510392),(7,53646050484)],[39,47,55,63,127]⟩ .empty .empty)) (.node 63 ⟨15,13411512622,0,107292100976,[(55,9425338834224),(47,25379956279308),(31,80469075726)],[63,127]⟩ (.node 55 ⟨14,1584301318326,0,11103520740904,[(39,21149963566090),(23,67057563105)],[55,63,127]⟩ .empty .empty) (.node 127 ⟨16,0,0,0,[(63,93880588354)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,127],17,127,-16010951193106,#[],[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,7,1,63],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07637
