import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,11,447],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057563101171,[],[[220550494265500000,4,6,7],[38972475286730000,7,7,8],[22112612527720000000,1,9],[1691742586018000000000,5,8,9],[57563101170000000,1,0],[57563101170000000,1,1],[57563101170000000,1,2],[57563101170000000,1,3],[57563101170000000,1,4],[57563101170000000,1,5],[57563101170000000,1,6],[57563101170000000,1,7],[57563101170000000,1,8]]⟩
def wire : List Int := ((([10,2,-23293330146269,40,0,0,0,2263068043822,0,0,1,1,0,2257311733705,0,1,0,5756310117,2,1,1,2257311733705,0,1,0,5756310117,3,2,1,2251555423588,0,2,2,11512620234,1,11512620234,5,2,1,2251555423588,0,1,1,11512620234,7,3,1,2245799113471] ++ [0,2,5,17268930351,3,17268930351,9,2,1,2251555423588,0,1,1,11512620234,11,3,1,4906202572741,0,2,9,-7963941447459,3,-7963941447459,13,3,1,2245799113471,0,2,9,17268930351,5,17268930351,15,4,1,4900446262624,0,3,13,-10618588596612,11,23025240468,7,-10618588596612,23,4]) ++ ([1,2400603563180,0,1,7,-619217798836,31,5,1,5215811472159,0,2,23,-14076039544895,15,-1576826047675,35,3,1,2245799113471,0,1,3,17268930351,39,4,1,2240042803354,0,2,35,23025240468,7,23025240468,43,4,1,4900446262624,0,2,35,-10618588596612,11,23025240468,47,5,1,4894689952507] ++ [0,3,43,28781550585,39,-13273235745765,15,28781550585,55,5,1,2394847253063,0,2,39,-774022248545,23,28781550585,63,6,1,5210055162042,0,3,55,-16891247453874,47,-1892191257210,31,34537860702,87,5,1,28781550583,0,1,23,11859110062985,95,6,1,2843989459562,0,2,87,-16891247453874,31,14230932075582])) ++ (([119,6,1,23025240466,0,2,87,34537860702,55,14230932075582,127,7,1,2838233149445,0,3,119,-19706455362853,95,40294170819,63,16602754088179,159,6,1,2389090942948,0,1,31,16960323175266,191,7,1,2383334632831,0,2,159,40294170819,63,19787043704477,223,7,1,17268930351,0,2,159,16602754088179] ++ [95,19787043704477,255,8,1,11512620234,0,3,223,46050480936,191,18974576100776,127,22613764233688,267,4,1,5414208619261,0,1,11,-2032024186080,271,5,1,5408452309144,0,2,267,28781550585,15,-2540030232600,287,6,1,5723817518679,0,2,271,-1892191257210,31,-3048036279120,299,5,1,5408452309144,0,2]) ++ ([267,28781550585,43,-2540030232600,303,6,1,5402695999027,0,3,299,34537860702,271,34537860702,47,-3048036279120,319,7,1,5718061208562,0,3,303,-2207556466745,287,40294170819,63,-3556042325640,351,7,1,3351995506082,0,2,287,16602754088179,95,-3556042325640,383,8,1,3346239195965,0,3,351,46050480936,319,18974576100776] ++ ([127,-4064048372160,415,7,1,2897096989468,0,2,287,19787043704477,159,-3556042325640,447,8,1,2891340679351,0,3,415,46050480936,319,22613764233688,191,-4064048372160,479,8,1,525274976871,0,3,415,18974576100776,351,22613764233688,223,-4064048372160,511,9,1,519518666754,0,4,479,51806791053,447,21346398113373,383,25440484762899] ++ [255,-4572054418680,959,9,1,2371822012597,0,1,447,4675668000786,1023,10,1,0,0,2,959,23718220125970,511,5195186667540]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023],40,1023,-23293330146269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2263068043822,0,14839409105248,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,2257311733705,0,14833652795131,[(0, 5756310117)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2257311733705,0,14833652795131,[(0, 5756310117)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,2251555423588,0,14822140174897,[(2, 11512620234),(1, 11512620234)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2251555423588,0,14822140174897,[(1, 11512620234)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2245799113471,0,14804871244546,[(5, 17268930351),(3, 17268930351)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2251555423588,0,22054114279305,[(1, 11512620234)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4906202572741,0,32678459186034,[(9, -7963941447459),(3, -7963941447459)],[11,15,31,43,47,63,95,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2245799113471,0,22036845348954,[(9, 17268930351),(5, 17268930351)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4900446262624,0,32655433945566,[(13, -10618588596612),(11, 23025240468),(7, -10618588596612)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2400603563180,0,15424089043382,[(7, -619217798836)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5215811472159,0,34232259993241,[(23, -14076039544895),(15, -1576826047675)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2245799113471,0,17010376187200,[(3, 17268930351)],[35,39,43,47,55,63,119,127,191,255,299,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2240042803354,0,16987350946732,[(35, 23025240468),(7, 23025240468)],[39,47,55,63,119,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4900446262624,0,37521342347488,[(35, -10618588596612),(11, 23025240468)],[43,47,63,127,191,255,299,303,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4894689952507,0,37492560796903,[(43, 28781550585),(39, -13273235745765),(15, 28781550585)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2394847253063,0,17761373195277,[(39, -774022248545),(23, 28781550585)],[55,63,119,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5210055162042,0,39384752054113,[(55, -16891247453874),(47, -1892191257210),(31, 34537860702)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,28781550583,0,3564978980397,[(23, 11859110062985)],[87,95,119,127,223,255,351,383,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,2843989459562,0,20456226434273,[(87, -16891247453874),(31, 14230932075582)],[95,127,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,23025240466,0,3530441119695,[(87, 34537860702),(55, 14230932075582)],[119,127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2838233149445,0,23236896482548,[(119, -19706455362853),(95, 40294170819),(63, 16602754088179)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2389090942948,0,17271936817975,[(31, 16960323175266)],[159,191,223,255,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,2383334632831,0,19597708349636,[(159, 40294170819),(63, 19787043704477)],[191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,17268930351,0,669182729796,[(159, 16602754088179),(95, 19787043704477)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,11512620234,0,623132248860,[(223, 46050480936),(191, 18974576100776),(127, 22613764233688)],[255,511,1023]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨26,5414208619261,0,42145203557221,[(11, -2032024186080)],[267,271,287,299,303,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,5408452309144,0,42116422006636,[(267, 28781550585),(15, -2540030232600)],[271,287,303,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5723817518679,0,44008613263846,[(271, -1892191257210),(31, -3048036279120)],[287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨29,5408452309144,0,46982330408558,[(267, 28781550585),(43, -2540030232600)],[299,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,5402695999027,0,46947792547856,[(299, 34537860702),(271, 34537860702),(47, -3048036279120)],[303,319,383,447,511,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,5718061208562,0,49155349014601,[(303, -2207556466745),(287, 40294170819),(63, -3556042325640)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3351995506082,0,27860757692281,[(287, 16602754088179),(95, -3556042325640)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,3346239195965,0,30635671430439,[(351, 46050480936),(319, 18974576100776),(127, -4064048372160)],[383,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,2897096989468,0,24221569559369,[(287, 19787043704477),(159, -3556042325640)],[415,447,479,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,2891340679351,0,26541584780913,[(415, 46050480936),(319, 22613764233688),(191, -4064048372160)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,525274976871,0,5246993458593,[(415, 18974576100776),(351, 22613764233688),(223, -4064048372160)],[479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,519518666754,0,5195186667540,[(479, 51806791053),(447, 21346398113373),(383, 25440484762899),(255, -4572054418680)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨38,2371822012597,0,23718220125970,[(447, 4675668000786)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨39,0,0,0,[(959, 23718220125970),(511, 5195186667540)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,267,271,287,299,303,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(39, 777, 5328164783796493),(38, 177, -2369252735083992),(37, 600, 382180556059795),(36, 94, -189222753135473),(35, 177, -3196845971223114),(34, 33, -633697454390120),(33, 194, -4365367649559492),(32, 36, -831173697447996),(31, 96, -3713592924876856),(30, 37, -1317746213709983),(29, 8, -273835581092701),(28, 22, -826944911285584),(27, 11, -383087814437038),(26, 3, -99816080548371),(25, 135, 32207928071265),(24, 25, -63006915731733),(23, 48, -826922302397394),(22, 11, -202951039020990),(21, 62, -1391847151148912),(20, 11, -113702261947166),(19, 14, -319704783543390),(18, 3, -36056700064254),(17, 37, -1356535116321062),(16, 8, -191596632069674),(15, 18, -606614384509422),(14, 5, -161405694033085),(13, 5, -116178835225495),(12, 2, -46517584571134),(11, 11, -389514593948916),(10, 3, -71634030253209),(9, 8, -263037836679622),(8, 2, -46517584571134),(7, 3, -93720007990131),(6, 1, -23276061215918),(5, 3, -69776376856701),(4, 1, -23276061215918),(3, 2, -46552122431836),(2, 1, -23287573836152),(1, 1, -23287573836152),(0, 1, -23293330146269)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,8,[]⟩,⟨95,4,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩]
def batchB020 : List Choice := [⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,3,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB020))
end NOTTKernel.R04690

namespace NOTTKernel.R04690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,11,447],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04690
