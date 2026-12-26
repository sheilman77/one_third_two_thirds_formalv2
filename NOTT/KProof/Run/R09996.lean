import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,5,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005531383887,[],[[241879646073500000,0,3,4],[341861247223100000,0,4,5],[392625253722500000,0,5,6],[2217167304770000000,1,6],[1541199703100000,4,5,6],[7901976980000000,1,0],[7901976980000000,1,1],[7901976980000000,1,2],[7901976980000000,1,3],[7901976980000000,1,4],[7901976980000000,1,5]]⟩
def wire : List Int := (([7,7,-5128734148625,23,0,0,0,226457916663,0,0,1,1,0,225667718965,0,1,0,790197698,2,1,0,225667718965,0,1,0,790197698,3,2,1,224877521267,0,2,2,1580395396,1,1580395396,5,2,1,225999514651,0,1,1,-663591372,7,3,1,226331310337] ++ [0,2,5,-995387058,3,-4361367210,15,4,1,225541112639,0,1,7,3160790792,19,3,1,224087323569,0,1,3,2421167053829,23,4,1,225541112639,0,2,19,-5815156280,7,2421957251527,31,5,1,224750914941,0,2,23,3950988490,15,3950988490,37,3,1,208675326539,0,1]) ++ ([5,3470585036567,39,4,1,209007122225,0,2,37,-1327182744,7,3487909224679,47,5,1,208216924527,0,2,39,3950988490,15,3505233412791,55,5,1,208216924527,0,2,39,2422747449225,23,86620940560,63,6,1,207426726829,0,3,55,4741186188,47,4741186188,31,103945128672,71,4,1,18904583508] ++ ([0,1,7,4755959444541,79,5,1,18114385810,0,2,71,3950988490,15,4963386171370,87,5,1,18114385810,0,2,71,2422747449225,23,4963386171370,95,6,1,17324188112,0,3,87,4741186188,79,4741186188,31,5170812898199,103,5,1,1580395396,0,2,71,3505233412791,39,1037133634145,111,6] ++ [1,790197698,0,3,103,4741186188,79,3522557600903,47,1244560360974,119,6,1,790197698,0,3,103,2423537646923,87,103945128672,55,1244560360974,127,7,1,0,0,4,119,5531383886,111,5531383886,95,121269316784,63,1451987087803])))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127],23,127,-5128734148625,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,226457916663,0,1561053221641,[],[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,225667718965,0,1560263023943,[(0, 790197698)],[1,3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,225667718965,0,1560263023943,[(0, 790197698)],[2,3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,224877521267,0,1558682628547,[(2, 1580395396),(1, 1580395396)],[3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,225999514651,0,1562048608699,[(1, -663591372)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,226331310337,0,1563043995757,[(5, -995387058),(3, -4361367210)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,225541112639,0,1559883204965,[(7, 3160790792)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,224087323569,0,1330897529140,[(3, 2421167053829)],[19,23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,225541112639,0,1336712685420,[(19, -5815156280),(7, 2421957251527)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,224750914941,0,1555932216475,[(23, 3950988490),(15, 3950988490)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,208675326539,0,1046079021475,[(5, 3470585036567)],[37,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,209007122225,0,1047406204219,[(37, -1327182744),(7, 3487909224679)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,208216924527,0,1250091744860,[(39, 3950988490),(15, 3505233412791)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,208216924527,0,1250091744860,[(39, 2422747449225),(23, 86620940560)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,207426726829,0,1451987087803,[(55, 4741186188),(47, 4741186188),(31, 103945128672)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,18904583508,0,129961491462,[(7, 4755959444541)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,18114385810,0,126010502972,[(71, 3950988490),(15, 4963386171370)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,18114385810,0,109476512558,[(71, 2422747449225),(23, 4963386171370)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,17324188112,0,121269316784,[(87, 4741186188),(79, 4741186188),(31, 5170812898199)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1580395396,0,10272570074,[(71, 3505233412791),(39, 1037133634145)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,790197698,0,5531383886,[(103, 4741186188),(79, 3522557600903),(47, 1244560360974)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,790197698,0,5531383886,[(103, 2423537646923),(87, 103945128672),(55, 1244560360974)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 5531383886),(111, 5531383886),(95, 121269316784),(63, 1451987087803)],[127]⟩]))))))).toArray,[3,5,7,15,19,23,31,37,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(22, 90, 83822628313215),(21, 24, 43356763152349),(20, 20, 23795367616504),(19, 7, 6954385544459),(18, 22, 28347774024447),(17, 8, 17414794427087),(16, 6, -1602733364099),(15, 3, -1123174441216),(14, 24, -49436272447589),(13, 9, -10009784625800),(12, 7, -11436740999408),(11, 4, -6586674789278),(10, 1, -1658022505732),(9, 8, -28897166830765),(8, 5, -13547204336222),(7, 2, -5410393003404),(6, 3, -15381570402463),(5, 3, -15391052774839),(4, 1, -5128607542299),(3, 2, -10252727111062),(2, 1, -5127943950927),(1, 1, -5127943950927),(0, 1, -5128734148625)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [45,46,52,56,57,60,61,63,64,66,67,69,70,73,74,76,77,82,93,95]
def hB000P00000_2 : List Nat := [103,105,106,108,109,111,112,114,118,119]
def batchB000 : List Choice := [⟨3,124,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,91,[33,34,40,44,47,49,50,52,53,55,56,59,60,62,68,70,71,73,74,76,77,79,82,86]⟩]
def batchB002 : List Choice := [⟨7,75,[18,19,25,29,30,33,34,36,37,39,40,42,43,46,47,49,55,57,58,60,61,63,64,66,70]⟩]
def batchB003 : List Choice := [⟨15,63,[1,2,8,9,11,12,14,15,16,19,20,21,23,24,28,29,30,32,33,34,37,38,39,41,42,43,45,46,47,49,50,51,53,54,55,56,59,60,61]⟩]
def batchB004 : List Choice := [⟨19,48,[1,2,6,9,17,19,21,22,24,31,34,35,37,39,40,42,44,46,47]⟩,⟨23,20,[1,4,7,8,10,14,15,18,19]⟩,⟨31,15,[1,2,4,5,6,8,9,10,12,13,14]⟩,⟨37,6,[1,4]⟩]
def batchB008 : List Choice := [⟨39,3,[1]⟩,⟨47,3,[2]⟩,⟨55,2,[]⟩,⟨63,2,[1]⟩,⟨71,6,[4,5]⟩,⟨79,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 499826541790707763116963769399565908902371591914877010270661250764026461425824425731290308952637143739770551354704512876984787991701383478782660368188869988660317441827348308472280509752357331200445707433243837918335643264147696980676002140553758758097427064613583830468007559197359484674663248290671124410270633355174871046759457111703020058561427157037097040720407087065468380856531510181686744696207037969672767606471332143593631330401615516081719027843003106890420720747632943600706117451184978699251798353968296899615626459196515972820243136293356134068886243140304962666482022175108332607471638)] 12 210110226551278389156607666696382068739)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 379288828514316890243324114261499434384482273634246963703064453511570717932265265787418494520259197660663925903907977981019429452347566315223625700312000283206654872420831748035350131701635551641206559643792133002049672827754039533047264456128715749216831193784065392662)] 2 112663),(Sparse.frame 126 [(4503599627370496, 8, 124467414917776010311568365465606685452982490949108151455288750246133762490445563129450962753545684487672274719925552862513484687402984818835719132966269780118948682304104419683014203492227580583202266043192611849463447410444302286631592971412759224959467399820604303286239254)] 3 264353823),(Sparse.frame 127 [(1125899906842624, 18, 499826541790707763116963769399565908902371591914877010270661250764026461425824425731290308952637143739770551354704512876984787991701383478782660368188869988660317441827348308472280509752357331200445707433243837918335643264147696980676002140553758758097427064613583830468007559197359484674663248290671124410270633355174871046759457111703020058561427157037097040720407087065468380856531510181686744696207037969672767606471332143593631330401615516081719027843003106890420720747632943600706117451184978699251798353968296899615626459196515972820243136293356134068886243140304962666482022175108332607471638)] 7 5831730280660929165343)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 124 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 28 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB008)))
end NOTTKernel.R09996

namespace NOTTKernel.R09996
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,5,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09996
