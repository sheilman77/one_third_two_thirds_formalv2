module

public import NOTT.KProof.SharedStart
public import NOTT.KProof.Replay2
public import NOTT.KProof.Codec
public import NOTT.KProof.Prices
public import NOTT.KProof.FastBoard
public import NOTT.KProof.NaturalStart

public import NOTT.KProof.Swift

@[expose] public section

namespace NOTTKernel.R11050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1224787557415130902262355,[],[[6073558845850000000000000000,8,3,4],[500000000000000000,24,4,1214711769170000,6827272709332647],[20151576490261804524710000000,1,0],[20151576490261804524710000000,1,1],[20151576490261804524710000000,1,2],[20151576490261804524710000000,1,3],[20151576490261804524710000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨5,5066358380652,0,30298612712934,[(0,16589595163)],[16,17,19,23,31]⟩ (.node 3 ⟨2,5049768785489,0,25248843927445,[(1,33179190326)],[3,7,15,19,23,31]⟩ (.node 1 ⟨1,5066358380652,0,25298612712934,[(0,16589595163)],[1,3,7,15,17,19,23,31]⟩ (.node 0 ⟨0,5082947975815,0,25331791903260,[],[0,1,3,7,15,16,17,19,23,31]⟩ .empty .empty) .empty) (.node 15 ⟨4,16589595163,0,99537570978,[(7,20066358380652)],[15,31]⟩ (.node 7 ⟨3,5033179190326,0,25182485546793,[(3,49768785489)],[7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨8,5016589595163,0,30099537570978,[(19,66358380652),(7,66358380652)],[23,31]⟩ (.node 19 ⟨7,5033179190326,0,30182485546793,[(17,49768785489),(3,49768785489)],[19,23,31]⟩ (.node 17 ⟨6,5049768785489,0,30248843927445,[(16,33179190326),(1,33179190326)],[17,19,23,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(23,25082947975815),(15,82947975815)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,16,17,19,23,31],10,31,-17665592308931,#[],[0,1,3,7,15,16,17,19,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11050

namespace NOTTKernel.R11051
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,0],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015462565425,[],[[49967152347850000,8,3,4],[500328476521500000,6,4],[30925130850000000,1,0],[30925130850000000,1,1],[30925130850000000,1,2],[30925130850000000,1,3],[30925130850000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 16 ⟨5,5009085287125,0,30035956644240,[(0,474967526679)],[16,17,19,23,31]⟩ (.node 3 ⟨2,5477867787634,0,27861213951764,[(1,6185026170)],[3,7,15,19,23,31]⟩ (.node 1 ⟨1,5480960300719,0,27870491491019,[(0,3092513085)],[1,3,7,15,17,19,23,31]⟩ (.node 0 ⟨0,5484052813804,0,27876676517189,[],[0,1,3,7,15,16,17,19,23,31]⟩ .empty .empty) .empty) (.node 15 ⟨4,474967526679,0,2849805160074,[(7,19999230991480)],[15,31]⟩ (.node 7 ⟨3,5474775274549,0,27848843899424,[(3,9277539255)],[7,15,23,31]⟩ .empty .empty) .empty)) (.node 23 ⟨8,4999807747870,0,29998846487220,[(19,12370052340),(7,1899870106716)],[23,31]⟩ (.node 19 ⟨7,5002900260955,0,30014309052645,[(17,9277539255),(3,1424902580037)],[19,23,31]⟩ (.node 17 ⟨6,5005992774040,0,30026679104985,[(16,6185026170),(1,949935053358)],[17,19,23,31]⟩ .empty .empty) .empty) (.node 31 ⟨9,0,0,0,[(23,24999038739350),(15,2374837633395)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,16,17,19,23,31],10,31,-23890736222367,#[],[1,3,7,15,16,17,19,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(15,15)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,0],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11051

namespace NOTTKernel.R11052
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,1],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1219830417845713984916965,[],[[6073558845850000000000000000,8,3,4],[500000000000000000,24,4,1214711769170000,6827272709332647],[10237297351427969833930000000,1,0],[10237297351427969833930000000,1,1],[10237297351427969833930000000,1,2],[10237297351427969833930000000,1,3],[10237297351427969833930000000,1,4]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨4,8427758429,0,50566550574,[(7,20033711033716)],[15,31]⟩ (.node 3 ⟨2,5025283275287,0,25126416376435,[(1,16855516858)],[3,7,15,19,23,31]⟩ (.node 1 ⟨1,5033711033716,0,25151699651722,[(0,8427758429)],[1,3,7,15,17,19,23,31]⟩ (.node 0 ⟨0,5042138792145,0,25168555168580,[],[0,1,3,7,15,17,19,23,31]⟩ .empty .empty) .empty) (.node 7 ⟨3,5016855516858,0,25092705342719,[(3,25283275287)],[7,15,23,31]⟩ .empty .empty)) (.node 23 ⟨7,5008427758429,0,30050566550574,[(19,33711033716),(7,33711033716)],[23,31]⟩ (.node 19 ⟨6,5016855516858,0,30092705342719,[(17,25283275287),(3,25283275287)],[19,23,31]⟩ (.node 17 ⟨5,5025283275287,0,30126416376435,[(1,16855516858)],[17,19,23,31]⟩ .empty .empty) .empty) (.node 31 ⟨8,0,0,0,[(23,25042138792145),(15,42138792145)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,17,19,23,31],9,31,-19979414268089,#[],[0,1,3,7,15,17,19,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,1],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11052

namespace NOTTKernel.R11053
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,3],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨5101789430514000000000,51034566951652047342344304,[1,1,1,1,1,1,2,3],[[71520412577324335966338060000,8,3,4],[1277150224594713014439571500000000,10,0],[6672897196261800000,24,4,1214711769170000,6827272709332647],[33345293013891105827580000000,1,0],[33345293013891105827580000000,1,1],[33345293013891105827580000000,1,2],[33345293013891105827580000000,1,3],[33345293013891105827580000000,1,4],[1,33,0,1,1277150224594713014439571500000000],[1,34,0,1,34483056064057251389868430500000000],[1,33,1,1,1277150224594713014439571500000000],[1,34,1,0,1277150224594713014439571500000000],[1,33,3,1,1277150224594713014439571500000000],[1,34,3,0,1277150224594713014439571500000000],[1,33,7,1,1277150224594713014439571500000000],[1,34,7,0,1277150224594713014439571500000000],[1,33,15,1,1277150224594713014439571500000000],[1,34,15,0,1277150224594713014439571500000000],[1,33,19,1,1277150224594713014439571500000000],[1,34,19,0,1277150224594713014439571500000000],[1,33,23,1,2554300449189426028879143000000000],[1,34,23,0,1277150224594713014439571500000000],[1,33,31,1,3831450673784139043318714500000000],[1,34,31,0,1277150224594713014439571500000000]]⟩

noncomputable def catalog : SiteCache.Index := (.node 15 ⟨4,187569487797,250333778371,1125416926782,[(7,5610091035304)],[15,31]⟩ (.node 3 ⟨2,1590745846570,250333778371,8140645120700,[(1,1307199894)],[3,7,15,19,23,31]⟩ (.node 1 ⟨1,1591399446517,250333778371,8142605920541,[(0,653599947)],[1,3,7,15,19,23,31]⟩ (.node 0 ⟨0,1592053046464,-6759012016022,8143913120435,[],[0,1,3,7,15,19,23,31]⟩ .empty .empty) .empty) (.node 7 ⟨3,1590092246623,250333778371,8138030720912,[(3,1960799841)],[7,15,23,31]⟩ .empty .empty)) (.node 23 ⟨6,1402522758826,250333778371,8415136552956,[(19,2614399788),(7,750277951188)],[23,31]⟩ (.node 19 ⟨5,1403176358773,250333778371,8418404552691,[(3,562708463391)],[19,23,31]⟩ .empty .empty) (.node 31 ⟨7,0,250333778371,0,[(23,7012613794130),(15,937847438985)],[31]⟩ .empty .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,19,23,31],8,31,-7313621668530,#[],[0,1,3,7,15,19,23],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(0,120),(15,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,3],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11053

namespace NOTTKernel.R11054
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,7,0],0)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1223647478308886565192973,[],[[3718359705177180061880430000,7,3,4],[4214378993262017324944370000,7,4,5],[346944773256100000,24,5,1214711769170000,7714446721778647],[14892848564608490026760000000,1,0],[14892848564608490026760000000,1,1],[14892848564608490026760000000,1,2],[14892848564608490026760000000,1,3],[14892848564608490026760000000,1,4],[14892848564608490026760000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 32 ⟨7,4393080951628,0,28328695688383,[(0,12260397028)],[32,33,35,39,47,55,63]⟩ (.node 7 ⟨3,5129397689717,0,26954444071279,[(3,-2245731405351)],[7,15,23,31,39,47,55,63]⟩ (.node 1 ⟨1,4393080951628,0,23996916721895,[(0,12260397028)],[1,3,7,15,23,31,33,35,39,47,55,63]⟩ (.node 0 ⟨0,4405341348656,0,24021437515951,[],[0,1,3,7,15,23,31,32,33,35,39,47,55,63]⟩ .empty .empty) (.node 3 ⟨2,4380820554600,0,23960135530811,[(1,24520794056)],[3,7,15,23,31,35,39,47,55,63]⟩ .empty .empty)) (.node 23 ⟨5,3846462861079,0,23091037563502,[(7,5131739314552)],[23,31,55,63]⟩ (.node 15 ⟨4,1295195225666,0,7783431751024,[(7,15336809856204)],[15,31,47,63]⟩ .empty .empty) (.node 31 ⟨6,12260397028,0,85822779196,[(23,19171012320255),(15,6414674143190)],[31,63]⟩ .empty .empty))) (.node 47 ⟨11,1282934828638,0,8980543800466,[(39,19171012320255),(15,61301985140)],[47,63]⟩ (.node 35 ⟨9,4368560157572,0,28242872909187,[(33,36781191084),(3,36781191084)],[35,39,47,55,63]⟩ (.node 33 ⟨8,4380820554600,0,28291914497299,[(32,24520794056),(1,24520794056)],[33,35,39,47,55,63]⟩ .empty .empty) (.node 39 ⟨10,5117137292689,0,31985758584772,[(35,-2994308540468),(7,49041588112)],[39,47,55,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,23005214784306),(47,7697608971828),(31,73562382168)],[63]⟩ (.node 55 ⟨12,3834202464051,0,26839417248357,[(39,6414674143190),(23,61301985140)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,23,31,32,33,35,39,47,55,63],14,63,-18047728184871,#[],[0,1,3,7,15,23,31,32,33,35,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := []
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,7,0],0) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11054

namespace NOTTKernel.R11055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096

noncomputable def key : Node := ([0,1,3,7,7,0],3)
noncomputable def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023631786492,[],[[33491744116140000,7,3,4],[33730896010440000,7,4,5],[327773598734200000,6,5],[39386310820000000,1,0],[39386310820000000,1,1],[39386310820000000,1,2],[39386310820000000,1,3],[39386310820000000,1,4],[39386310820000000,1,5]]⟩

noncomputable def catalog : SiteCache.Index := (.node 32 ⟨7,4231164176792,0,27062025815118,[(0,213414464202)],[32,33,35,39,47,55,63]⟩ (.node 7 ⟨3,5265200047755,0,27619064408030,[(3,-2485496006775)],[7,15,23,31,39,47,55,63]⟩ (.node 1 ⟨1,4440640009912,0,24316885625576,[(0,3938631082)],[1,3,7,15,23,31,33,35,39,47,55,63]⟩ (.node 0 ⟨0,4444578640994,0,24324762887740,[],[0,1,3,7,15,23,31,32,33,35,39,47,55,63]⟩ .empty .empty) (.node 3 ⟨2,4436701378830,0,24305069732330,[(1,7877262164)],[3,7,15,23,31,35,39,47,55,63]⟩ .empty .empty)) (.node 23 ⟨5,4398964806904,0,26607203305626,[(7,3464940963404)],[23,31,55,63]⟩ (.node 15 ⟨4,1079649705053,0,6691312694520,[(7,16742201370808)],[15,31,47,63]⟩ .empty .empty) (.node 31 ⟨6,213414464202,0,1493901249414,[(23,20927751713510),(15,4331176204255)],[31,63]⟩ .empty .empty))) (.node 47 ⟨11,866235240851,0,6063646685957,[(39,20927751713510),(15,1067072321010)],[47,63]⟩ (.node 35 ⟨9,4223286914628,0,27034455397544,[(33,11815893246),(3,640243392606)],[35,39,47,55,63]⟩ (.node 33 ⟨8,4227225545710,0,27050209921872,[(32,7877262164),(1,426828928404)],[33,35,39,47,55,63]⟩ .empty .empty) (.node 39 ⟨10,5051785583553,0,31176948742169,[(35,-3313994675700),(7,853657856808)],[39,47,55,63]⟩ .empty .empty)) (.node 63 ⟨13,0,0,0,[(55,25113302056212),(47,5197411445106),(31,1280486785212)],[63]⟩ (.node 55 ⟨12,4185550342702,0,29298852398914,[(39,4331176204255),(23,1067072321010)],[55,63]⟩ .empty .empty) .empty)))
noncomputable def view : Image := ⟨[0,1,3,7,15,23,31,32,33,35,39,47,55,63],14,63,-21721909187035,#[],[1,3,7,15,23,31,32,33,35,39,47,55],true,catalog⟩
noncomputable def q0 : List (Nat × Nat) := [(15,7)]
noncomputable def qs : List (Nat × Nat) := q0
noncomputable def row : Evidence := ⟨key,packet,[]⟩
theorem checked : Rapid.certify row view qs = true := by decide +kernel
theorem excluded : Impossible ([0,1,3,7,7,0],3) := by
  intro α R A L g
  exact FastBoard.certified row checked
end NOTTKernel.R11055
