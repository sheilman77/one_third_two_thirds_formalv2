module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,5,15,63],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002837240902,[],[[477901008396600000,0,1,2],[66412582874600000,2,1,2],[19463691292710000,7,3,4],[618117471778000000000,5,4,6],[66412582874600000000,25,6,20,157],[4053201290000000,1,0],[4053201290000000,1,1],[4053201290000000,1,2],[4053201290000000,1,3],[4053201290000000,1,4],[4053201290000000,1,5],[4053201290000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,1215960386,0,718645908416,[(7,9722177985920)],[15,31,47,63,127]⟩ (.node 3 ⟨3,2026600644,0,3152432965928,[(2,810640258),(1,2657313955242)],[3,7,15,23,31,47,63,127]⟩ (.node 1 ⟨1,1330683578265,0,7138403898791,[(0,405320129)],[1,3,5,7,15,21,23,31,47,63,127]⟩ (.node 0 ⟨0,1331088898394,0,5810962881557,[],[0,1,2,3,5,7,15,21,23,31,47,63,127]⟩ .empty .empty) (.node 2 ⟨2,2431920773,0,3153648926315,[(0,1328656977621)],[2,3,7,15,23,31,47,63,127]⟩ .empty .empty)) (.node 7 ⟨5,2431760456866,0,12871368390816,[(5,3985970932863),(3,-7289201568666)],[7,15,23,31,47,63,127]⟩ (.node 5 ⟨4,3760417434487,0,18185996301300,[(1,-80457628478)],[5,7,15,21,23,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨10,810640257,0,716213987642,[(15,2026600645)],[47,63,127]⟩ (.node 23 ⟨8,3141489322452,0,20270420266527,[(21,5314627910484),(7,-2838915462344)],[23,31,63,127]⟩ (.node 21 ⟨7,4470146300073,0,26913705154632,[(5,-2129186596758)],[21,23,31,63,127]⟩ .empty .empty) (.node 31 ⟨9,710944825972,0,5687153287647,[(23,12152722482400),(15,-3548644327930)],[31,63,127]⟩ .empty .empty)) (.node 127 ⟨12,0,0,0,[(63,4973776540901)],[127]⟩ (.node 63 ⟨11,710539505843,0,5684316046744,[(47,-4258373193516),(31,2431920774)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,127],13,127,-10505483458006,#[],[1,2,3,5,7,15,21,23,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,32),(2,4096),(3,16),(15,4),(47,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,5,15,63],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07619
