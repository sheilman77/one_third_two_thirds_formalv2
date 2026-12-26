import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13],5)
def packet : Insertion.Rows.Replay.Packet := ⟨9240000000000,92430733752338520,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,2,10,21,21,70],[[1066580623251528000000,0,4,5],[3039000002808000000000,1,4],[14015685147156000000000,1,5],[22153287385521600000000,1,6],[3116573008853304000000,22],[4666083803354820000000,23],[43905360483600000000,1,0],[43905360483600000000,1,1],[43905360483600000000,1,2],[43905360483600000000,1,3],[1,33,7,0,31165730088533040000000000],[1,34,7,1,10388576696177680000000000],[1,33,11,0,139982514100644600000000000],[1,34,11,1,46660838033548200000000000],[1,33,13,1,280140542399791920000000000],[1,34,13,0,140070271199895960000000000],[1,33,15,1,108992298210614280000000000],[1,34,15,0,13624037276326785000000000],[1,33,23,0,31165730088533040000000000],[1,34,23,1,10388576696177680000000000],[1,33,31,1,77826568122081240000000000],[1,34,31,0,7075142556552840000000000],[1,33,39,0,31165730088533040000000000],[1,34,39,1,10388576696177680000000000],[1,33,47,1,77826568122081240000000000],[1,34,47,0,7075142556552840000000000],[1,33,55,0,62331460177066080000000000],[1,34,55,1,10388576696177680000000000],[1,33,63,1,93321676067096400000000000],[1,34,63,0,3332917002396300000000000],[1,33,77,1,280140542399791920000000000],[1,34,77,0,140070271199895960000000000],[1,33,79,1,389132840610406200000000000],[1,34,79,0,38913284061040620000000000],[1,33,95,1,466959408732487440000000000],[1,34,95,0,22236162320594640000000000],[1,33,111,1,466959408732487440000000000],[1,34,111,0,22236162320594640000000000],[1,33,127,1,1027240493532071280000000000],[1,34,127,0,14674864193315304000000000]]⟩
def wire : List Int := (([7,5,-3731718101530,21,0,0,0,426229372050,0,0,1,1,0,425754205811,0,1,0,475166239,2,1,0,425754205811,0,1,0,475166239,3,2,0,425279039572,0,2,2,950332478,1,950332478,5,2,1,425279039572,0,1,1,950332478,7,3,1,424803873333] ++ [-1124304837249,2,5,1425498717,3,1425498717,9,2,1,425279039572,0,1,1,950332478,11,3,1,424803873333,-5049874246055,2,9,1425498717,3,1425498717,13,3,1,424803873333,15159120259729,2,9,1425498717,5,1425498717,15,4,1,424328707094,1474462908693,3,13,1900664956,11,1900664956,7,1900664956,23,4]) ++ ([1,391914262913,-1124304837249,1,7,131558441680,31,5,1,391439096674,765708068891,2,23,2375831195,15,164448052100,39,4,1,273118969143,-1124304837249,1,7,1761047650582,47,5,1,272643802904,765708068891,2,39,2375831195,15,1912732554772,55,5,1,240229358723,-1124304837249,2,39,164448052100,23,758424520950,63,6,1,239754192484] ++ ([360705303289,3,55,2850997434,47,197337662520,31,910109425140,77,4,1,185049680849,15159120259729,1,13,959016769936,79,5,1,184574514610,4211394378900,2,77,2375831195,15,1198770962420,95,6,1,151684904190,2406511073657,2,79,197337662520,31,1438525154904,111,6,1,32889610420,2406511073657,2,79,2064417458962,47,1438525154904,127,7] ++ [1,0,1588188765510,3,111,230227272940,95,1061794329330,63,1678279347388])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127],21,127,-3731718101530,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,426229372050,0,2223375590415,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] [⟨1,425754205811,0,2222900424176,[(0, 475166239)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,425754205811,0,2462179450421,[(0, 475166239)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,425279039572,0,2461229117943,[(2, 950332478),(1, 950332478)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,425279039572,0,2221950091698,[(1, 950332478)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,424803873333,-1124304837249,2459803619226,[(5, 1425498717),(3, 1425498717)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,425279039572,0,2221950091698,[(1, 950332478)],[9,11,13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,424803873333,-5049874246055,2459803619226,[(9, 1425498717),(3, 1425498717)],[11,15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,424803873333,15159120259729,2220524592981,[(9, 1425498717),(5, 1425498717)],[13,15,31,47,63,77,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,424328707094,1474462908693,2457902954270,[(13, 1900664956),(11, 1900664956),(7, 1900664956)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,391914262913,-1124304837249,2439554865772,[(7, 131558441680)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,391439096674,765708068891,2500319484234,[(23, 2375831195),(15, 164448052100)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,273118969143,-1124304837249,1671128259039,[(7, 1761047650582)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,272643802904,765708068891,1668752427844,[(39, 2375831195),(15, 1912732554772)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,240229358723,-1124304837249,1681130344822,[(39, 164448052100),(23, 758424520950)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,239754192484,360705303289,1678279347388,[(55, 2850997434),(47, 197337662520),(31, 910109425140)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,185049680849,15159120259729,1261507823045,[(13, 959016769936)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,184574514610,4211394378900,1259131991850,[(77, 2375831195),(15, 1198770962420)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,151684904190,2406511073657,1061794329330,[(79, 197337662520),(31, 1438525154904)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,32889610420,2406511073657,230227272940,[(79, 2064417458962),(47, 1438525154904)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,1588188765510,0,[(111, 230227272940),(95, 1061794329330),(63, 1678279347388)],[127]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(20, 70, 66923530200018),(19, 21, 40833969078770),(18, 21, 3288427466268),(17, 10, 16353430969310),(16, 2, 24778539851138),(15, 28, -51323141719568),(14, 6, -20672595652134),(13, 11, -11987413184100),(12, 3, -9276372872289),(11, 11, -30862156832182),(10, 3, -14164840498995),(9, 8, -18020028243576),(8, 2, 22860506311266),(7, 3, -26336224050453),(6, 1, -3730292602813),(5, 3, -14559515824035),(4, 1, -3730292602813),(3, 2, -7460585205626),(2, 1, -3731242935291),(1, 1, -3731242935291),(0, 1, -3731718101530)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,16,[]⟩,⟨7,18,[15]⟩,⟨9,10,[]⟩]
def batchB003 : List Choice := [⟨11,92,[1,2,3,4,5,6,20,21,23,27,28,32,33,35,43,44,49,50,52,60,61,66,68,76,81]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB006 : List Choice := [⟨23,23,[1,6,7,11,14,15,16,20,22]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,6,[1,2]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB006))
end NOTTKernel.R01454

namespace NOTTKernel.R01454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01454
