import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018570577302,[],[[278894437505600000,4,4,5],[115055128783400000,4,6,7],[30231860493060000,7,7,8],[303731828780400000,6,8],[20633974780000000,1,0],[20633974780000000,1,1],[20633974780000000,1,2],[20633974780000000,1,3],[20633974780000000,1,4],[20633974780000000,1,5],[20633974780000000,1,6],[20633974780000000,1,7],[20633974780000000,1,8]]⟩
def wire : List Int := ((([9,7,-29482061271454,34,0,0,0,3055888865101,0,0,1,1,0,3053825467623,0,1,0,2063397478,2,1,0,3053825467623,0,1,0,2063397478,3,2,1,4085645563466,0,2,2,-2063640191686,1,-2063640191686,5,2,1,3051762070145,0,1,1,4126794956,7,3,1,4286617316493] ++ [0,2,5,-3704565739044,3,-602915259081,15,4,1,4571349203275,0,1,7,-1138927547128,23,4,1,1292574393455,0,1,7,11976171692152,31,5,1,1577306280237,0,2,23,-1423659433910,15,14970214615190,47,5,1,7238955164104,0,1,15,-13338029804145,63,6,1,4244912241066,0,2,47,17964257538228]) ++ ([31,-16005635764974,79,5,1,3334974384209,0,1,15,6181874095330,95,6,1,340931461171,0,2,79,17964257538228,31,7418248914396,111,6,1,6002580345038,0,2,79,-16005635764974,47,7418248914396,127,7,1,3008537422000,0,3,111,20958300461266,95,-18673241725803,63,8654623733462,175,6,1,4529083978845,0,1] ++ [47,16259227111554,191,7,1,1535041055807,0,2,175,20958300461266,63,18969098296813,239,7,1,3292709159779,0,2,175,8654623733462,111,18969098296813,255,8,1,298666236741,0,3,239,23952343384304,191,9890998552528,127,21678969482072,259,3,1,3786979326725,0,1,3,895998710223,263,4,1,3987951079752,0,2])) ++ (([259,-803887012108,7,1194664946964,271,5,1,4272682966534,0,2,263,-1423659433910,15,1493331183705,279,5,1,993908156714,0,2,263,14970214615190,23,1493331183705,287,6,1,1278640043496,0,3,279,-1708391320692,271,17964257538228,31,1791997420446,303,6,1,6940288927363,0,2,271,-16005635764974,47,1791997420446,319,7] ++ [1,3946246004325,0,3,303,20958300461266,287,-18673241725803,63,2090663657187,335,6,1,3036308147468,0,2,271,7418248914396,79,1791997420446,351,7,1,42265224430,0,3,335,20958300461266,287,8654623733462,95,2090663657187,367,7,1,5703914108297,0,3,335,-18673241725803,303,8654623733462,111,2090663657187,383,8,1,2709871185259]) ++ ([0,4,367,23952343384304,351,-21340847686632,319,9890998552528,127,2389329893928,431,7,1,4230417742104,0,2,303,18969098296813,175,2090663657187,447,8,1,1236374819066,0,3,431,23952343384304,319,21678969482072,191,2389329893928,495,8,1,2994042923038,0,3,431,9890998552528,367,21678969482072,239,2389329893928,511,9,1,0] ++ [0,4,495,26946386307342,447,11127373371594,383,24388840667331,255,2687996130669])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511],34,511,-29482061271454,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3055888865101,0,19411042263914,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,3053825467623,0,19408978866436,[(0, 2063397478)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,3053825467623,0,20442862359757,[(0, 2063397478)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,4085645563466,0,22506502551443,[(2, -2063640191686),(1, -2063640191686)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3051762070145,0,19404852071480,[(1, 4126794956)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4286617316493,0,23109417810524,[(5, -3704565739044),(3, -602915259081)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4571349203275,0,27527120167472,[(7, -1138927547128)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1292574393455,0,11133246118372,[(7, 11976171692152)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1577306280237,0,12556905552282,[(23, -1423659433910),(15, 14970214615190)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,7238955164104,0,49512350518238,[(15, -13338029804145)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4244912241066,0,31548092980010,[(47, 17964257538228),(31, -16005635764974)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3334974384209,0,23102914176114,[(15, 6181874095330)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,340931461171,0,5138656637886,[(79, 17964257538228),(31, 7418248914396)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6002580345038,0,45325266074007,[(79, -16005635764974),(47, 7418248914396)],[111,127,239,255,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3008537422000,0,24366965612741,[(111, 20958300461266),(95, -18673241725803),(63, 8654623733462)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,4529083978845,0,33537295144463,[(47, 16259227111554)],[175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1535041055807,0,12578994683197,[(175, 20958300461266),(63, 18969098296813)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,3292709159779,0,26640339514973,[(175, 8654623733462),(111, 18969098296813)],[239,255,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,298666236741,0,2687996130669,[(239, 23952343384304),(191, 9890998552528),(127, 21678969482072)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3786979326725,0,24160552996551,[(3, 895998710223)],[259,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3987951079752,0,24964440008659,[(259, -803887012108),(7, 1194664946964)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4272682966534,0,29666874252389,[(263, -1423659433910),(15, 1493331183705)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,993908156714,0,9994225393469,[(263, 14970214615190),(23, 1493331183705)],[279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,1278640043496,0,11702616714161,[(279, -1708391320692),(271, 17964257538228),(31, 1791997420446)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6940288927363,0,53764643314932,[(271, -16005635764974),(47, 1791997420446)],[303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,3946246004325,0,32806342853666,[(303, 20958300461266),(287, -18673241725803),(63, 2090663657187)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3036308147468,0,24006293441965,[(271, 7418248914396),(79, 1791997420446)],[335,351,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,42265224430,0,3047992980699,[(335, 20958300461266),(287, 8654623733462),(95, 2090663657187)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5703914108297,0,48341184051635,[(335, -18673241725803),(303, 8654623733462),(111, 2090663657187)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,2709871185259,0,24388840667331,[(367, 23952343384304),(351, -21340847686632),(319, 9890998552528),(127, 2389329893928)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,4230417742104,0,35079716755898,[(303, 18969098296813),(175, 2090663657187)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,1236374819066,0,11127373371594,[(431, 23952343384304),(319, 21678969482072),(191, 2389329893928)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨32,2994042923038,0,26946386307342,[(431, 9890998552528),(367, 21678969482072),(239, 2389329893928)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(495, 26946386307342),(447, 11127373371594),(383, 24388840667331),(255, 2687996130669)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,259,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(33, 300, 569999097102807),(32, 51, -983970648915056),(31, 68, -660453508457884),(30, 14, -401089402419147),(29, 136, -3220165373886900),(28, 28, -1148510787673179),(27, 42, -324247646796984),(26, 11, -277943951335559),(25, 42, -1370514495808844),(24, 11, -523894740468944),(23, 22, -380324568908126),(22, 8, -139006563125781),(21, 8, -260321231089121),(20, 5, -156792601361752),(19, 2, -61295278710878),(18, 45, -134180619217308),(17, 9, -201359553101490),(16, 12, -163371094584309),(15, 3, -92126734186707),(14, 24, -624008312190309),(13, 6, -249011279896047),(12, 9, -105738126678072),(11, 3, -82344703822944),(10, 9, -304841146452717),(9, 3, -140904415521369),(8, 6, -121795688956188),(7, 3, -61545028391094),(6, 3, -100890326108934),(5, 3, -97473543467550),(4, 1, -29475871079020),(3, 2, -63087276131324),(2, 1, -29479997873976),(1, 1, -29479997873976),(0, 1, -29482061271454)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,45,[]⟩]
def batchB001 : List Choice := [⟨5,52,[]⟩]
def batchB002 : List Choice := [⟨7,46,[]⟩,⟨15,18,[]⟩]
def batchB004 : List Choice := [⟨23,47,[38]⟩,⟨31,18,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,6,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def batchB016 : List Choice := [⟨259,12,[]⟩,⟨263,11,[]⟩,⟨271,6,[]⟩,⟨279,8,[]⟩,⟨287,4,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB016)))⟩
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB016)))
end NOTTKernel.R10300

namespace NOTTKernel.R10300
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10300
