import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044591045968,[],[[12439495556100000,4,3,4],[34610082432410000,7,4,5],[332966353553000000,4,5,6],[16124821614480000000,1,7],[1478024984966000000000,5,6,7],[55738807460000000,1,0],[55738807460000000,1,1],[55738807460000000,1,2],[55738807460000000,1,3],[55738807460000000,1,4],[55738807460000000,1,5],[55738807460000000,1,6]]⟩
def wire : List Int := (([8,2,-12805646803367,29,0,0,0,1651499326666,0,0,1,1,0,1654981398685,0,1,0,-3482072019,2,1,1,2748558550165,0,1,0,-1097059223499,3,2,1,2752040622184,0,2,2,-6964144038,1,-2194118446998,5,2,1,1649407517939,0,1,1,11147761492,7,3,1,4475947184556] ++ ([0,2,5,-8479618999851,3,-5171719687116,9,2,1,1515956609614,0,1,1,278049578142,11,3,1,2613015833113,0,2,9,-3291177670497,3,417074367213,13,3,1,1510382728868,0,2,9,16721642238,5,417074367213,15,4,1,4336922395485,0,3,13,-11306158666468,11,-6895626249488,7,556099156284,23,4] ++ [1,264470464508,0,1,7,16845906880192,31,5,1,125445675437,0,2,23,695123945355,15,21057383600240,34,2,1,2631929871744,0,1,2,233257356842,35,3,1,2635411943763,0,2,34,-10446216057,3,349886035263,39,4,1,4359318506135,0,2,35,-6895626249488,7,466514713684,43,4,1,2496387154692])) ++ (([0,2,35,556099156284,11,466514713684,47,5,1,4220293717064,0,3,43,-8619532811860,39,695123945355,15,583143392105,55,5,1,147841786087,0,2,39,21057383600240,23,583143392105,63,6,1,8816997016,0,3,55,834148734426,47,25268860320288,31,699772070526,71,4,1,4601587364022,0,1,7,-502560717864] ++ [79,5,1,4462562574951,0,2,71,695123945355,15,-628200897330,87,5,1,390110643974,0,2,71,21057383600240,23,-628200897330,95,6,1,251085854903,0,3,87,834148734426,79,25268860320288,31,-753841076796,103,5,1,4484958685601,0,2,71,583143392105,39,-628200897330,111,6,1,4345933896530,0,3]) ++ ([103,834148734426,79,699772070526,47,-753841076796,119,6,1,273481965553,0,3,103,25268860320288,87,699772070526,55,-753841076796,127,7,1,134457176482,0,4,119,973173523497,111,29480337040336,95,816400748947,63,-879481256262,223,7,1,116628678421,0,1,95,941200235374,255,8,1,0,0,2,223,933029427368] ++ [127,1075657411856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255],29,255,-12805646803367,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1651499326666,0,9965025741289,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,1654981398685,0,9968507813308,[(0, -3482072019)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2748558550165,0,13258295220513,[(0, -1097059223499)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,2752040622184,0,13265259364551,[(2, -6964144038),(1, -2194118446998)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1649407517939,0,9957360051816,[(1, 11147761492)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4475947184556,0,18436979051667,[(5, -8479618999851),(3, -5171719687116)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1515956609614,0,10663894802130,[(1, 278049578142)],[9,11,13,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2613015833113,0,15057705576872,[(9, -3291177670497),(3, 417074367213)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1510382728868,0,10647173159892,[(9, 16721642238),(5, 417074367213)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4336922395485,0,21953331826360,[(13, -11306158666468),(11, -6895626249488),(7, 556099156284)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,264470464508,0,1591072171475,[(7, 16845906880192)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,125445675437,0,895948226120,[(23, 695123945355),(15, 21057383600240)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2631929871744,0,15181636024715,[(2, 233257356842)],[34,35,39,43,47,55,63,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,2635411943763,0,15192082240772,[(34, -10446216057),(3, 349886035263)],[35,39,43,47,55,63,103,111,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4359318506135,0,22087708490260,[(35, -6895626249488),(7, 466514713684)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2496387154692,0,16845503664022,[(35, 556099156284),(11, 466514713684)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4220293717064,0,25465036475882,[(43, -8619532811860),(39, 695123945355),(15, 583143392105)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,147841786087,0,1030324890020,[(39, 21057383600240),(23, 583143392105)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,8816997016,0,196176155594,[(55, 834148734426),(47, 25268860320288),(31, 699772070526)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4601587364022,0,23765761997408,[(7, -502560717864)],[71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4462562574951,0,27143089983030,[(71, 695123945355),(15, -628200897330)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,390110643974,0,2708378397168,[(71, 21057383600240),(23, -628200897330)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,251085854903,0,1874229662742,[(87, 834148734426),(79, 25268860320288),(31, -753841076796)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4484958685601,0,27317691255641,[(71, 583143392105),(39, -628200897330)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4345933896530,0,30555994452192,[(103, 834148734426),(79, 699772070526),(47, -753841076796)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,273481965553,0,2048830935353,[(103, 25268860320288),(87, 699772070526),(55, -753841076796)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,134457176482,0,1075657411856,[(119, 973173523497),(111, 29480337040336),(95, 816400748947),(63, -879481256262)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,116628678421,0,933029427368,[(95, 941200235374)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(223, 933029427368),(127, 1075657411856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(28, 160, 692928838655596),(27, 28, 43917421684282),(26, 132, 480899814640018),(25, 24, 24690895547272),(24, 40, -839873764697232),(23, 9, -185775746240042),(22, 28, 17563815093810),(21, 6, -10750327366816),(20, 11, -235943020199535),(19, 3, -62041639134857),(18, 40, 88269251798764),(17, 9, -3616836460454),(16, 20, -418283008107355),(15, 6, -82726224425542),(14, 6, -121714331897520),(13, 3, -41893040308843),(12, 1, -13669448670024),(11, 11, -10412941424807),(10, 3, -9996236340689),(9, 8, -170961145722103),(8, 2, -24895264401687),(7, 3, -43901025726603),(6, 1, -12531079297244),(5, 3, -60533956981265),(4, 1, -12797981113894),(3, 2, -28912917493288),(2, 1, -13902706026866),(1, 1, -12809128875386),(0, 1, -12805646803367)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03659

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03659

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03659

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03659

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03659

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03659

namespace NOTTKernel.R03659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03659
