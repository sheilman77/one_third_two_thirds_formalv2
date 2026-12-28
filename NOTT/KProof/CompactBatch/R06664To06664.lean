module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,5,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002488804722,[],[[646766169154200000,0,0,1],[323383084577100000,0,3,4],[2989222634740000000,1,5],[4148007870000000,1,0],[4148007870000000,1,1],[4148007870000000,1,2],[4148007870000000,1,3],[4148007870000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 10 ⟨6,300166665835,0,2098677856123,[(2,829601574)],[10,11,15,31,63]⟩ (.node 3 ⟨3,300166665835,0,2098677856123,[(2,829601574),(1,829601574)],[3,7,11,15,23,31,63]⟩ (.node 1 ⟨1,300581466622,0,2099922258484,[(0,414800787)],[1,3,5,7,11,15,21,23,31,63]⟩ (.node 0 ⟨0,300996267409,0,2100751860058,[],[0,1,2,3,5,7,10,11,15,21,23,31,63]⟩ .empty .empty) (.node 2 ⟨2,300581466622,0,2099922258484,[(0,6468076492329)],[2,3,7,10,11,15,23,31,63]⟩ .empty .empty)) (.node 7 ⟨5,299751865048,0,2097018652975,[(5,1244402361),(3,1244402361)],[7,15,23,31,63]⟩ (.node 5 ⟨4,300166665835,0,2098677856123,[(1,829601574)],[5,7,15,21,23,31,63]⟩ .empty .empty) .empty)) (.node 23 ⟨10,299337064261,0,2094944649040,[(21,1659203148),(7,3235490048919)],[23,31,63]⟩ (.node 15 ⟨8,299337064261,0,2094944649040,[(11,1659203148),(7,1659203148)],[15,31,63]⟩ (.node 11 ⟨7,299751865048,0,2097018652975,[(10,1244402361),(3,1244402361)],[11,15,31,63]⟩ .empty .empty) (.node 21 ⟨9,299751865048,0,2097018652975,[(5,3235075248132)],[21,23,31,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(31,1793533580844)],[63]⟩ (.node 31 ⟨11,298922263474,0,2092455844318,[(23,2074003935),(15,2074003935)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,63],13,63,-5446498586030,#[],[1,2,3,5,7,10,11,15,21,23,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,262144),(3,2),(5,16),(7,4),(15,3),(21,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,5,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06664
