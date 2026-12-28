module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06656
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,2,5,15,15],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005082812559,[],[[875229696638600000,0,0,1],[35788304510500000,0,4,5],[4449099942540000,7,5,6],[22245499712700000000,25,6,20,157],[7261160800000000,1,0],[7261160800000000,1,1],[7261160800000000,1,2],[7261160800000000,1,3],[7261160800000000,1,4],[7261160800000000,1,5],[7261160800000000,1,6]]⟩

noncomputable def catalog : SiteCache.Index := (.node 21 ⟨9,447814458573,0,3243831356923,[(5,2178348240)],[21,23,31,63,95,127]⟩ (.node 5 ⟨4,448540574653,0,3159708872095,[(1,1452232160)],[5,7,15,21,23,31,47,63,79,95,111,127]⟩ (.node 2 ⟨2,449266690733,0,3161887220335,[(0,8753023082466)],[2,3,7,10,11,15,23,31,47,63,79,95,111,127]⟩ (.node 1 ⟨1,449266690733,0,3161887220335,[(0,726116080)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127]⟩ (.node 0 ⟨0,449992806813,0,3163339452495,[],[0,1,2,3,5,7,10,11,15,21,23,31,47,63,79,95,111,127]⟩ .empty .empty) .empty) (.node 3 ⟨3,448540574653,0,3159708872095,[(2,1452232160),(1,1452232160)],[3,7,11,15,23,31,47,63,79,95,111,127]⟩ .empty .empty)) (.node 11 ⟨7,447814458573,0,3156804407775,[(10,2178348240),(3,2178348240)],[11,15,31,47,63,79,95,111,127]⟩ (.node 10 ⟨6,448540574653,0,3159708872095,[(2,1452232160)],[10,11,15,31,47,63,79,95,111,127]⟩ (.node 7 ⟨5,447814458573,0,3156804407775,[(5,2178348240),(3,2178348240)],[7,15,23,31,47,63,79,95,111,127]⟩ .empty .empty) .empty) (.node 15 ⟨8,557670721565,0,3706085722735,[(11,-439425051968),(7,-439425051968)],[15,31,47,63,79,95,111,127]⟩ .empty .empty))) (.node 79 ⟨14,556944605485,0,4257221399580,[(15,3630580400)],[79,95,111,127]⟩ (.node 47 ⟨12,1452232160,0,10891741200,[(15,3138975492130)],[47,63,111,127]⟩ (.node 31 ⟨11,556944605485,0,3899338354475,[(23,-549281314960),(15,3630580400)],[31,63,95,127]⟩ (.node 23 ⟨10,447088342493,0,3240200776523,[(21,2904464320),(7,2904464320)],[23,31,63,95,127]⟩ .empty .empty) .empty) (.node 63 ⟨13,726116080,0,5808928640,[(47,4356696480),(31,3337310936430)],[63,127]⟩ .empty .empty)) (.node 111 ⟨16,726116080,0,5808928640,[(79,3695193981535),(47,4356696480)],[111,127]⟩ (.node 95 ⟨15,556218489405,0,4449747915240,[(79,4356696480),(31,4356696480)],[95,127]⟩ .empty .empty) (.node 127 ⟨17,0,0,0,[(111,5082812560),(95,3893529425835),(63,5082812560)],[127]⟩ .empty .empty))))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,47,63,79,95,111,127],18,127,-6411632645470,#[],[1,2,3,5,7,10,11,15,21,23,31,47,63,79,95,111],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,69632),(5,2177),(7,2),(21,35),(23,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,2,5,15,15],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06656
