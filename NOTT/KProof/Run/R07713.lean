import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051396877737,[],[[47394173549880000,7,5,6],[26058264501200000,26,7,20000,163707],[236970867749400000000,26,8,20,177],[57107641930000000,1,0],[57107641930000000,1,1],[57107641930000000,1,2],[57107641930000000,1,3],[57107641930000000,1,4],[57107641930000000,1,5],[57107641930000000,1,6],[57107641930000000,1,7],[57107641930000000,1,8]]⟩
def wire : List Int := (([9,1,-44957711158987,26,0,0,0,5311979522748,0,0,1,1,1,5306268758555,0,1,0,5710764193,2,1,1,5306268758555,0,1,0,5710764193,3,2,1,5300557994362,0,2,2,11421528386,1,11421528386,5,2,1,5300557994362,0,1,1,11421528386,7,3,1,5294847230169] ++ ([0,2,5,17132292579,3,17132292579,15,4,1,6467118649559,0,1,7,-4689085677560,23,4,1,5289136465976,0,1,7,22843056772,31,5,1,6461407885366,0,2,23,-5861357096950,15,28553820965,47,5,1,544008346796,0,1,15,29615551513815,63,6,1,538297582603,0,2,47,34264585158] ++ [31,35538661816578,79,5,1,11200825240354,0,1,15,-23668532953975,95,6,1,11195114476161,0,2,79,34264585158,31,-28402239544770,111,6,1,5277714937591,0,2,79,35538661816578,47,-28402239544770,127,7,1,5272004173398,0,3,111,39975349351,95,41461772119341,63,-33135946135565,151,5,1,4762260411759,0,1])) ++ ([23,2634380271085,159,6,1,5934531831149,0,2,151,-7033628516340,31,3161256325302,191,7,1,11421528386,0,2,159,41461772119341,63,3688132379519,223,7,1,10668238421944,0,2,159,-33135946135565,95,3688132379519,255,8,1,4745128119181,0,3,223,47384882422104,191,-37869652726360,127,4215008433736,335,6,1,6455697121173] ++ ([0,1,79,28470768715086,351,7,1,6449986356980,0,2,335,39975349351,95,33215896834267,367,7,1,532586818410,0,2,335,41461772119341,111,33215896834267,383,8,1,526876054217,0,3,367,45686113544,351,47384882422104,127,37961024953448,479,8,1,5923110302763,0,2,351,4215008433736,223,37961024953448,511,9] ++ [1,0,0,3,479,53307992724867,383,4741884487953,255,42706153072629])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511],26,511,-44957711158987,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5311979522748,0,33519627732359,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨1,5306268758555,0,33513916968166,[(0, 5710764193)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] [⟨2,5306268758555,0,33513916968166,[(0, 5710764193)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend [⟨3,5300557994362,0,33502495439780,[(2, 11421528386),(1, 11421528386)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5300557994362,0,33502495439780,[(1, 11421528386)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5294847230169,0,33485363147201,[(5, 17132292579),(3, 17132292579)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6467118649559,0,38174448824761,[(7, -4689085677560)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5289136465976,0,38201937445416,[(7, 22843056772)],[23,31,63,95,127,151,159,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6461407885366,0,44063294542366,[(23, -5861357096950),(15, 28553820965)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,544008346796,0,8558897310946,[(15, 29615551513815)],[47,63,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,538297582603,0,8524632725788,[(47, 34264585158),(31, 35538661816578)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,11200825240354,0,73542129252342,[(15, -23668532953975)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,11195114476161,0,84164681560742,[(79, 34264585158),(31, -28402239544770)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5277714937591,0,38003467435764,[(79, 35538661816578),(47, -28402239544770)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5272004173398,0,42702909441401,[(111, 39975349351),(95, 41461772119341),(63, -33135946135565)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨15,4762260411759,0,39264643949270,[(23, 2634380271085)],[151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5934531831149,0,46298272465610,[(151, -7033628516340),(31, 3161256325302)],[159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,11421528386,0,4836500346269,[(159, 41461772119341),(63, 3688132379519)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,10668238421944,0,90091035494733,[(159, -33135946135565),(95, 3688132379519)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4745128119181,0,42706153072629,[(223, 47384882422104),(191, -37869652726360),(127, 4215008433736)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨20,6455697121173,0,46249342720838,[(79, 28470768715086)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6449986356980,0,52126766910057,[(335, 39975349351),(95, 33215896834267)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,532586818410,0,4787570601497,[(335, 41461772119341),(111, 33215896834267)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,526876054217,0,4741884487953,[(367, 45686113544),(351, 47384882422104),(127, 37961024953448)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,5923110302763,0,53307992724867,[(351, 4215008433736),(223, 37961024953448)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 53307992724867),(383, 4741884487953),(255, 42706153072629)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(25, 135, 751132069082784),(24, 30, -1178872812345375),(23, 45, -137778484344516),(22, 9, -69175063120599),(21, 12, -526559548176909),(20, 3, -134430889470834),(19, 60, -2307210402288960),(18, 18, -1386191814535362),(17, 18, -171314688669750),(16, 9, -429969834468417),(15, 3, -126798669737916),(14, 24, -1022138236016904),(13, 6, -258424871013390),(12, 9, -691191656262531),(11, 3, -219843195616092),(10, 9, -147693994691073),(9, 3, -59990942212722),(8, 6, -301037817133293),(7, 3, -134701810551171),(6, 3, -148837596754167),(5, 3, -134770339721487),(4, 1, -44940578866408),(3, 2, -89881157732816),(2, 1, -44952000394794),(1, 1, -44952000394794),(0, 1, -44957711158987)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,21,[]⟩,⟨3,20,[]⟩,⟨5,20,[]⟩]
def batchB004 : List Choice := [⟨7,19,[]⟩,⟨15,16,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,1,[]⟩,⟨383,0,[]⟩]
def batchB023 : List Choice := [⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB023))⟩
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB023))
end NOTTKernel.R07713

namespace NOTTKernel.R07713
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07713
