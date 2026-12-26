import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048319236271,[],[[20313409154100000,4,4,5],[48375216494340000,7,5,6],[1271914136220000000,1,7],[26447435110290000000,1,8],[2198146942435000000000,5,6,8],[53688040300000000,1,0],[53688040300000000,1,1],[53688040300000000,1,2],[53688040300000000,1,3],[53688040300000000,1,4],[53688040300000000,1,5],[53688040300000000,1,6]]⟩
def wire : List Int := (([9,7,-27100872757308,28,0,0,0,2809516552859,0,0,1,1,0,2804147748829,0,1,0,5368804030,2,1,0,2804147748829,0,1,0,5368804030,3,2,1,2798778944799,0,2,2,10737608060,1,10737608060,5,2,1,6214080055066,0,1,1,-6819864612474,7,3,1,6208711251036] ++ ([0,2,5,16106412090,3,-10229796918711,11,3,1,2793410140769,0,1,3,16106412090,15,4,1,6218130608871,0,2,11,-13698881872408,7,-37677431340,21,3,1,5990788997631,0,1,5,669873172305,23,4,1,5985420193601,0,2,21,21475216120,7,893164229740,31,5,1,5994839551436,0,2] ++ [23,-47096789175,15,1116455287175,47,5,1,361220079117,0,1,15,29284552648770,63,6,1,137929021682,0,2,47,1339746344610,31,35141463178524,69,3,1,6649939015600,0,1,5,-1307576881602,71,4,1,6644570211570,0,2,69,21475216120,7,-1743435842136,79,5,1,6653989569405,0,2,71,-47096789175])) ++ ([15,-2179294802670,85,4,1,6426647958165,0,2,69,893164229740,21,-1743435842136,87,5,1,6421279154135,0,3,85,26844020150,71,1116455287175,23,-2179294802670,95,6,1,6430698511970,0,3,87,-56516147010,79,1339746344610,31,-2615153763204,111,6,1,797079039651,0,2,79,35141463178524,47,-2615153763204,127,7] ++ ([1,573787982216,0,3,111,1563037402045,95,40998373708278,63,-3051012723738,159,6,1,5867648137814,0,1,31,763148481732,191,7,1,10737608060,0,2,159,40998373708278,63,890339895354,223,7,1,6303507098348,0,2,159,-3051012723738,95,890339895354,255,8,1,446596568594,0,3,223,46855284238032,191,-3486871684272] ++ [127,1017531308976,367,7,1,350482471057,0,1,111,3126175980158,383,8,1,127191413622,0,2,367,1786328459480,127,3572772548752,511,9,1,0,0,2,383,1144722722598,255,4019369117346])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,367,383,511],28,511,-27100872757308,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2809516552859,0,18380467273580,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,367,383,511]⟩] (HAppend.hAppend [⟨1,2804147748829,0,18375098469550,[(0, 5368804030)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,367,383,511]⟩] [⟨2,2804147748829,0,18375098469550,[(0, 5368804030)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,367,383,511]⟩])) (HAppend.hAppend [⟨3,2798778944799,0,18364360861490,[(2, 10737608060),(1, 10737608060)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6214080055066,0,32025565302558,[(1, -6819864612474)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6208711251036,0,32009458890468,[(5, 16106412090),(3, -10229796918711)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2793410140769,0,18348254449400,[(3, 16106412090)],[11,15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6218130608871,0,32047136321808,[(11, -13698881872408),(7, -37677431340)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5990788997631,0,36538678933897,[(5, 669873172305)],[21,23,31,63,85,87,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5985420193601,0,36517203717777,[(21, 21475216120),(7, 893164229740)],[23,31,63,87,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5994839551436,0,36564300506952,[(23, -47096789175),(15, 1116455287175)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,361220079117,0,2762583673038,[(15, 29284552648770)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,137929021682,0,1422837328428,[(47, 1339746344610),(31, 35141463178524)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,6649939015600,0,41173068767705,[(5, -1307576881602)],[69,71,79,85,87,95,111,127,223,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6644570211570,0,41151593551585,[(69, 21475216120),(7, -1743435842136)],[71,79,87,95,111,127,223,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,6653989569405,0,41198690340760,[(71, -47096789175),(15, -2179294802670)],[79,95,111,127,223,255,367,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,6426647958165,0,45686196852768,[(69, 893164229740),(21, -1743435842136)],[85,87,95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,6421279154135,0,45659352832618,[(85, 26844020150),(71, 1116455287175),(23, -2179294802670)],[87,95,127,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6430698511970,0,45715868979628,[(87, -56516147010),(79, 1339746344610),(31, -2615153763204)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,797079039651,0,6057227162236,[(79, 35141463178524),(47, -2615153763204)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,573787982216,0,4717495271350,[(111, 1563037402045),(95, 40998373708278),(63, -3051012723738)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5867648137814,0,41530871141352,[(31, 763148481732)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,10737608060,0,532497433074,[(159, 40998373708278),(63, 890339895354)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6303507098348,0,50874653355378,[(159, -3051012723738),(95, 890339895354)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,446596568594,0,4019369117346,[(223, 46855284238032),(191, -3486871684272),(127, 1017531308976)],[255,511]⟩] (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨25,350482471057,0,2931051182078,[(111, 3126175980158)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,127191413622,0,1144722722598,[(367, 1786328459480),(127, 3572772548752)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(383, 1144722722598),(255, 4019369117346)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,367,383]⟩
def initial : Sparse.Cells := [(27, 186, 975591897593714),(26, 70, 122109657233286),(25, 14, -47011410025678),(24, 116, 307104832166432),(23, 37, -1367187149579206),(22, 23, 19825554277922),(21, 9, -316987195141476),(20, 56, -55962793903868),(19, 14, -90777873747890),(18, 28, -1047670356994000),(17, 10, -361549465083666),(16, 2, -69318712453197),(15, 9, -350221532195824),(14, 4, -148960166439162),(13, 1, -35222945447354),(12, 14, -44637372490060),(11, 5, -43753741342762),(10, 9, -323855531477064),(9, 4, -139072916169627),(8, 1, -33245495393447),(7, 5, -190176504586612),(6, 2, -54137319866256),(5, 3, -108528388681520),(4, 1, -33915368565752),(3, 2, -54169532690436),(2, 1, -27095503953278),(1, 1, -27095503953278),(0, 1, -27100872757308)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,8,[]⟩,⟨7,10,[]⟩,⟨11,11,[]⟩,⟨15,9,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,25,[1]⟩,⟨63,3,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB018 : List Choice := [⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB018)⟩
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB018)
end NOTTKernel.R09056

namespace NOTTKernel.R09056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09056
