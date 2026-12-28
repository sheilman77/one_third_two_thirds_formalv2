module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R06796
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,3,27],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012063801936,[],[[547140456885400000,0,2,3],[10030851253600000,7,0,1],[17627551528930000,7,3,4],[10050957590160000000,1,5],[759670027533000000000,5,4,5],[20106336560000000,1,0],[20106336560000000,1,1],[20106336560000000,1,2],[20106336560000000,1,3],[20106336560000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨7,4021267312,0,269553335355,[(11,8042534624),(7,8811594319200)],[15,31,63]⟩ (.node 3 ⟨3,2208930480768,0,11292088768979,[(2,113219492278),(1,-4397754624978)],[3,7,11,15,19,23,27,31,59,63]⟩ (.node 1 ⟨1,10053168279,0,2494568885367,[(0,1254412566924)],[1,3,5,7,11,15,19,23,27,31,59,63]⟩ (.node 0 ⟨0,1264465735203,0,5003394019215,[],[0,1,2,3,5,7,11,15,19,23,27,31,59,63]⟩ .empty .empty) (.node 2 ⟨2,2265540226907,0,11461918007396,[(0,-1001074491704)],[2,3,7,11,15,19,23,27,31,59,63]⟩ .empty .empty)) (.node 7 ⟨5,2206919847112,0,11284046234355,[(5,-6596631937467),(3,6031900968)],[7,15,23,31,63]⟩ (.node 5 ⟨4,8042534623,0,2488536984399,[(1,4021267312)],[5,7,15,23,31,63]⟩ .empty .empty) (.node 11 ⟨6,6031900968,0,279606503635,[(3,12080100308254)],[11,15,27,31,59,63]⟩ .empty .empty))) (.node 31 ⟨11,245425731483,0,1717980120381,[(27,10053168280),(23,11014492899000),(15,-1207022320855)],[31,63]⟩ (.node 23 ⟨9,2448324311283,0,14935371599181,[(19,8042534624),(7,-965617856684)],[23,31,63]⟩ (.node 19 ⟨8,2450334944939,0,14945424767461,[(3,-724213392513)],[19,23,27,31,59,63]⟩ .empty .empty) (.node 27 ⟨10,247436365139,0,1486628824490,[(19,14282998888054),(11,-965617856684)],[27,31,59,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(59,12063801936),(31,1472554388898)],[63]⟩ (.node 59 ⟨12,2010633656,0,14074435592,[(27,1227128657415)],[59,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,59,63],14,63,-8345704625998,#[],[1,2,3,5,7,11,15,19,23,27,31,59],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,4),(5,4),(7,5),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,3,27],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06796

namespace NOTTKernel.R06797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,0,1,3,3,31],1)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010731227682,[],[[804213202736400000,0,0,1],[1852050708900000,0,2,3],[4989925356430000,7,0,1],[7201774649520000,7,3,4],[5007810735900000000,1,5],[221184929309000000000,5,4,5],[17885379470000000,1,0],[17885379470000000,1,1],[17885379470000000,1,2],[17885379470000000,1,3],[17885379470000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 11 ⟨6,5365613841,0,310001289380,[(3,2721418842525)],[11,15,27,31,63]⟩ (.node 3 ⟨3,906331725653,0,3932386243717,[(2,449241260202),(1,-1794778071838)],[3,7,11,15,19,23,27,31,63]⟩ (.node 1 ⟨1,8942689734,0,1221698628870,[(0,624805668324)],[1,3,5,7,11,15,19,23,27,31,63]⟩ (.node 0 ⟨0,633748358058,0,2471309965518,[],[0,1,2,3,5,7,11,15,19,23,27,31,63]⟩ .empty .empty) (.node 2 ⟨2,1130952355754,0,4606248134020,[(0,7544928029668)],[2,3,7,11,15,19,23,27,31,63]⟩ .empty .empty)) (.node 7 ⟨5,904543187706,0,4805889158705,[(5,-2692167107757),(3,5365613841)],[7,15,23,31,63]⟩ (.node 5 ⟨4,7154151787,0,1216333015029,[(1,3577075894)],[5,7,15,23,31,63]⟩ .empty .empty) .empty)) (.node 27 ⟨10,281384682228,0,1967904237649,[(19,3622384954337),(11,-1104076273548)],[27,31,63]⟩ (.node 19 ⟨8,1182350794040,0,6491255303798,[(3,-828057205161)],[19,23,27,31,63]⟩ (.node 15 ⟨7,3577075894,0,301058599645,[(11,7154151788),(7,3603864447248)],[15,31,63]⟩ .empty .empty) (.node 23 ⟨9,1180562256093,0,7362969680839,[(19,7154151788),(7,-1104076273548)],[23,31,63]⟩ .empty .empty)) (.node 63 ⟨12,0,0,0,[(31,1677576865686)],[63]⟩ (.node 31 ⟨11,279596144281,0,1957173009967,[(27,8942689735),(23,4504830559060),(15,-1380095341935)],[31,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,63],13,63,-6008412103927,#[],[1,2,3,5,7,11,15,19,23,27,31],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(1,16384),(5,16),(15,2)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,0,1,3,3,31],1) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R06797
