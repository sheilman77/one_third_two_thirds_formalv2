module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R10923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,1,3,7,5],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216309278643140016151407,[],[[88333408920805865007827600000,0,1,2],[1153615343190161647869720000,7,1,2],[1006546113240304915246970000,7,4,5],[94970294391600000,24,5,1214711769170000,7714446721778647],[2662515788364241624150000000,1,0],[2662515788364241624150000000,1,1],[2662515788364241624150000000,1,2],[2662515788364241624150000000,1,3],[2662515788364241624150000000,1,4],[2662515788364241624150000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 23 ⟨7,125457137565,0,754934716385,[(7,4147109454072)],[23,31,55,63]⟩ (.node 5 ⟨3,2350178002704,0,10690595540459,[(1,4965030649620)],[5,7,15,23,31,37,39,47,55,63]⟩ (.node 1 ⟨1,1196711065600,0,4888784290421,[(0,-233856775716)],[1,3,5,7,11,15,23,31,37,39,47,55,63]⟩ (.node 0 ⟨0,962854289884,0,4421070738989,[],[0,1,3,5,7,11,15,23,31,37,39,47,55,63]⟩ .empty .empty) (.node 3 ⟨2,8767563979,0,1324953785558,[(1,2375887003242)],[3,7,11,15,23,31,39,47,55,63]⟩ .empty .empty)) (.node 11 ⟨5,6575672984,0,1316186221578,[(3,6575672985)],[11,15,31,47,63]⟩ (.node 7 ⟨4,1162234501083,0,5938821533975,[(5,3563830504863),(3,-3460400811312)],[7,15,23,31,39,47,55,63]⟩ .empty .empty) (.node 15 ⟨6,1160042610088,0,7083520907098,[(11,-4613867748416),(7,8767563980)],[15,31,47,63]⟩ .empty .empty))) (.node 47 ⟨11,1036777363518,0,7257441544626,[(39,10959454975),(15,616326232850)],[47,63]⟩ (.node 37 ⟨9,2226912756134,0,12175724926178,[(5,369795739710)],[37,39,47,55,63]⟩ (.node 31 ⟨8,123265246570,0,862856725990,[(23,10959454975),(15,5183886817590)],[31,63]⟩ .empty .empty) (.node 39 ⟨10,1038969254513,0,6236007418073,[(37,4751774006484),(7,493060986280)],[39,47,55,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,13151345970),(47,6220664181108),(31,739591479420)],[63]⟩ (.node 55 ⟨12,2191890995,0,15343236965,[(39,5183886817590),(23,616326232850)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,5,7,11,15,23,31,37,39,47,55,63],14,63,-7929535257543,#[],[0,1,3,5,7,11,15,23,31,37,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,256),(1,16),(3,64497),(11,30)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,1,3,7,5],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R10923
