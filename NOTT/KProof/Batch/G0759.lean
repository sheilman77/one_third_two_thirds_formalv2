module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,15,47],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003370369261,[],[[909090909090900000,0,4,5],[9095723904140000000,1,6],[4814813230000000,1,0],[4814813230000000,1,1],[4814813230000000,1,2],[4814813230000000,1,3],[4814813230000000,1,4],[4814813230000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨6,910535353060,0,7282838380511,[(7,1925925292)],[15,31,47,63,111,127]⟩ (.node 3 ⟨3,911498315706,0,7287171712418,[(2,962962646),(1,962962646)],[3,7,15,31,47,63,111,127]⟩ (.node 1 ⟨1,911979797029,0,7288616156387,[(0,481481323)],[1,3,5,7,15,31,47,63,111,127]⟩ (.node 0 ⟨0,912461278352,0,7289579119033,[],[0,1,2,3,5,7,15,31,47,63,111,127]⟩ .empty .empty) (.node 2 ⟨2,911979797029,0,7288616156387,[(0,481481323)],[2,3,7,15,31,47,63,111,127]⟩ .empty .empty)) (.node 7 ⟨5,911016834383,0,7285245787126,[(5,1444443969),(3,1444443969)],[7,15,31,47,63,111,127]⟩ (.node 5 ⟨4,911498315706,0,7287171712418,[(1,962962646)],[5,7,15,31,47,63,111,127]⟩ .empty .empty) .empty)) (.node 63 ⟨9,909572390414,0,7276579123312,[(47,2888887938),(31,2888887938)],[63,127]⟩ (.node 47 ⟨8,910053871737,0,6370858583482,[(15,9093316497524)],[47,63,111,127]⟩ (.node 31 ⟨7,910053871737,0,7279949492573,[(15,2407406615)],[31,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨11,0,0,0,[(111,3370369261),(63,6367006732898)],[127]⟩ (.node 111 ⟨10,481481323,0,3851850584,[(47,5457434342484)],[111,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,111,127],12,127,-10651701552880,#[],[3,5,7,15,31,47,63,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,16),(5,8),(7,8),(15,4),(31,11)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,15,47],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10678

namespace NOTTKernel.R10679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,7,15,15,63],7)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨54000000000,540053279778132,[1,1,1,2,1,3,3,3,3,6,6],[[19641385357299000000,0,4,5],[164237176675800000,2,1,2],[208109871092880000000,1,6],[3549978079789800000,31],[76113968760000000,1,0],[76113968760000000,1,1],[76113968760000000,1,2],[76113968760000000,1,3],[76113968760000000,1,4],[76113968760000000,1,5],[1,34,3,1,159749013590541000000000],[1,34,5,1,319498027181082000000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 7 ⟨5,385811505554,0,3085646333668,[(5,182908607244),(3,-182062896480)],[7,15,31,47,63,127]⟩ (.node 2 ⟨2,325264825188,0,2843318660410,[(0,60969535748)],[2,3,7,15,31,47,63,127]⟩ (.node 1 ⟨1,386093409142,0,3025804412272,[(0,140951794)],[1,3,5,7,15,31,47,63,127]⟩ (.node 0 ⟨0,386234360936,0,2965257731906,[],[0,1,2,3,5,7,15,31,47,63,127]⟩ .empty .empty) .empty) (.node 5 ⟨4,446781041302,-5916630132983,3329524476660,[(1,-121375264320)],[5,7,15,31,47,63,127]⟩ (.node 3 ⟨3,325123873394,-2958315066492,2842895805028,[(2,281903588),(1,121939071496)],[3,7,15,31,47,63,127]⟩ .empty .empty) .empty)) (.node 47 ⟨8,385529601966,0,3084095863934,[(15,3637998343655)],[47,63,127]⟩ (.node 31 ⟨7,385529601966,0,3084095863934,[(15,704758970)],[31,63,127]⟩ (.node 15 ⟨6,385670553760,0,3084941574698,[(7,563807176)],[15,31,47,63,127]⟩ .empty .empty) .empty) (.node 127 ⟨10,0,0,0,[(63,2697720551204)],[127]⟩ (.node 63 ⟨9,385388650172,0,3083109201376,[(47,845710764),(31,845710764)],[63,127]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,127],11,127,-4269983192064,#[],[3,5,7,15,31,47,63],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(3,640),(5,640),(7,8),(15,4),(31,5)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,7,15,15,63],7) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10679
