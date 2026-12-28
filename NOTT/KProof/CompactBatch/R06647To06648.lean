module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06647
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,5,10],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001098682962,[],[[947368421052600000,0,0,1],[5264989033010000000,1,5],[1831138270000000,1,0],[1831138270000000,1,1],[1831138270000000,1,2],[1831138270000000,1,3],[1831138270000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨8,526682017128,0,3160275216595,[(11,732455308),(7,732455308)],[15,31,47,63]⟩ (.node 5 ⟨4,527048244782,0,3161923241038,[(1,366227654)],[5,7,15,21,23,31,47,63]⟩ (.node 2 ⟨2,527231358609,0,2109841003571,[(0,9473867324353)],[2,3,7,10,11,15,23,31,42,43,47,63]⟩ (.node 1 ⟨1,527231358609,0,2636156793045,[(0,183113827)],[1,3,5,7,11,15,21,23,31,43,47,63]⟩ (.node 0 ⟨0,527414472436,0,2636523020699,[],[0,1,2,3,5,7,10,11,15,21,23,31,42,43,47,63]⟩ .empty .empty) .empty) (.node 3 ⟨3,527048244782,0,2635607451564,[(2,366227654),(1,366227654)],[3,7,11,15,23,31,43,47,63]⟩ .empty .empty)) (.node 10 ⟨6,527048244782,0,2109291662090,[(2,366227654)],[10,11,15,31,42,43,47,63]⟩ (.node 7 ⟨5,526865130955,0,3161190785730,[(5,549341481),(3,549341481)],[7,15,23,31,47,63]⟩ .empty .empty) (.node 11 ⟨7,526865130955,0,2634874996256,[(10,549341481),(3,549341481)],[11,15,31,43,47,63]⟩ .empty .empty))) (.node 42 ⟨12,549341481,0,3296048886,[(10,1579496709903)],[42,43,47,63]⟩ (.node 23 ⟨10,526682017128,0,3686591006069,[(21,732455308),(7,732455308)],[23,31,63]⟩ (.node 21 ⟨9,526865130955,0,3687506575204,[(5,549341481)],[21,23,31,63]⟩ .empty .empty) (.node 31 ⟨11,526498903301,0,3685492323107,[(23,915569135),(15,915569135)],[31,63]⟩ .empty .empty)) (.node 47 ⟨14,183113827,0,1281796789,[(43,915569135),(15,2632494516505)],[47,63]⟩ (.node 43 ⟨13,366227654,0,2380479751,[(42,732455308),(11,2105995613204)],[43,47,63]⟩ .empty .empty) (.node 63 ⟨15,0,0,0,[(47,1098682962),(31,3158993419806)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,42,43,47,63],16,63,-7040392240778,#[],[1,2,3,5,7,10,11,15,21,23,31,42,43,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,584216281103),(5,34823),(7,2),(21,35),(23,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,5,10],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06647

namespace NOTTKernel.R06648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,5,11],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000414602712,[],[[950495049505000000,0,0,1],[4951186054020000000,1,5],[691004520000000,1,0],[691004520000000,1,1],[691004520000000,1,2],[691004520000000,1,3],[691004520000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨7,495256806306,0,2476491332886,[(10,207301356),(3,207301356)],[11,15,31,43,47,63]⟩ (.node 3 ⟨3,495325906758,0,2476767734694,[(2,138200904),(1,138200904)],[3,7,11,15,23,31,43,47,63]⟩ (.node 1 ⟨1,495395007210,0,2476975036050,[(0,69100452)],[1,3,5,7,11,15,21,23,31,43,47,63]⟩ (.node 0 ⟨0,495464107662,0,2477113236954,[],[0,1,2,3,5,7,10,11,15,21,23,31,43,47,63]⟩ .empty .empty) (.node 2 ⟨2,495395007210,0,2476975036050,[(0,9505019595502)],[2,3,7,10,11,15,23,31,43,47,63]⟩ .empty .empty)) (.node 7 ⟨5,495256806306,0,2971540837836,[(5,207301356),(3,207301356)],[7,15,23,31,47,63]⟩ (.node 5 ⟨4,495325906758,0,2971817239644,[(1,138200904)],[5,7,15,21,23,31,47,63]⟩ .empty .empty) (.node 10 ⟨6,495325906758,0,2476767734694,[(2,138200904)],[10,11,15,31,43,47,63]⟩ .empty .empty))) (.node 31 ⟨11,495118605402,0,3465830237814,[(23,345502260),(15,345502260)],[31,63]⟩ (.node 21 ⟨9,495256806306,0,3466590342786,[(5,207301356)],[21,23,31,63]⟩ (.node 15 ⟨8,495187705854,0,2971195335576,[(11,276401808),(7,276401808)],[15,31,47,63]⟩ .empty .empty) (.node 23 ⟨10,495187705854,0,3466244840526,[(21,276401808),(7,276401808)],[23,31,63]⟩ .empty .empty)) (.node 47 ⟨13,69100452,0,483703164,[(43,345502260),(15,2475593027010)],[47,63]⟩ (.node 43 ⟨12,138200904,0,898305876,[(11,1980474421608)],[43,47,63]⟩ .empty .empty) (.node 63 ⟨14,0,0,0,[(47,414602712),(31,2970711632412)],[63]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,43,47,63],15,63,-6817381315811,#[],[1,2,3,5,7,10,11,15,21,23,31,43,47],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,180391864960015),(5,336007),(7,2),(21,83),(23,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,5,11],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06648
