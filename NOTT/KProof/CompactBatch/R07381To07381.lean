module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R07381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,7,31,11],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002927423771,[],[[831491349149100000,0,0,1],[54338266706200000,0,5,6],[4358544599480000,7,0,1],[2699949215500000,7,5,6],[21792722997400000000,25,6,20,157],[4182033960000000,1,0],[4182033960000000,1,1],[4182033960000000,1,2],[4182033960000000,1,3],[4182033960000000,1,4],[4182033960000000,1,5],[4182033960000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,504216307887,0,3695373693607,[(11,1672813584),(7,-266756137424)],[15,31,63,79,95,127]⟩ (.node 3 ⟨3,437945476927,0,3296494097659,[(2,1089208578728),(1,-870872513104)],[3,7,11,15,23,31,63,75,79,95,127]⟩ (.node 1 ⟨1,2509220375,0,1554330868055,[(0,544604289364)],[1,3,5,7,11,15,23,31,63,75,79,95,127]⟩ (.node 0 ⟨0,547113509739,0,2643539446783,[],[0,1,2,3,5,7,11,15,23,31,63,75,79,95,127]⟩ .empty .empty) (.node 2 ⟨2,982549766291,0,4930306965751,[(0,7879477234939)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩ .empty .empty)) (.node 7 ⟨5,437527273531,0,3294821284075,[(5,-1306308769656),(3,1254610188)],[7,15,23,31,63,79,95,127]⟩ (.node 5 ⟨4,2091016979,0,1553076257867,[(1,836406792)],[5,7,15,23,31,63,79,95,127]⟩ .empty .empty) (.node 11 ⟨6,504634511283,0,3697464710587,[(3,-200067103068)],[11,15,31,63,75,79,95,127]⟩ .empty .empty))) (.node 75 ⟨11,338356769489,0,2705599545724,[(11,1208493634238)],[75,79,95,127]⟩ (.node 31 ⟨9,503798104491,0,3692864473231,[(23,-333445171780),(15,2091016980)],[31,63,95,127]⟩ (.node 23 ⟨8,437109070135,0,3292730267095,[(7,1672813584)],[23,31,63,95,127]⟩ .empty .empty) (.node 63 ⟨10,166277741794,0,1330221934352,[(31,2025122176182)],[63,127]⟩ .empty .empty)) (.node 95 ⟨13,337520362697,0,2700162901576,[(79,2509220376),(31,1541049117826)],[95,127]⟩ (.node 79 ⟨12,337938566093,0,2703090325348,[(75,2091016980),(15,1374771376032)],[79,95,127]⟩ .empty .empty) (.node 127 ⟨14,0,0,0,[(95,2362642538879),(63,1163944192558)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,75,79,95,127],15,127,-6158008218676,#[],[1,2,3,5,7,11,15,23,31,63,75,79,95],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,196672),(5,16),(7,3),(23,3),(63,3)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,7,31,11],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R07381
