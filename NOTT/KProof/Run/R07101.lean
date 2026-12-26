import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078735271656,[],[[46946277015020000,7,5,6],[2500000000000000000000,5,6,7],[305372298498000,12,4,6],[125000000000000000000,25,7,20,173],[98419089570000000,1,0],[98419089570000000,1,1],[98419089570000000,1,2],[98419089570000000,1,3],[98419089570000000,1,4],[98419089570000000,1,5],[98419089570000000,1,6],[98419089570000000,1,7]]⟩
def wire : List Int := (([8,1,-20105662444698,23,0,0,0,2578735271655,0,0,1,1,1,2568893362698,0,1,0,9841908957,2,1,1,2568893362698,0,1,0,9841908957,3,2,1,2559051453741,0,2,2,19683817914,1,19683817914,5,2,1,6225901168950,0,1,1,-7314015612504,7,3,1,6216059259993] ++ [0,2,5,29525726871,3,-10971023418756,11,3,1,2549209544784,0,1,3,29525726871,15,4,1,6206217351036,0,2,11,-14628031225008,7,39367635828,21,3,1,5910686961495,0,1,5,945642622365,23,4,1,5900845052538,0,2,21,39367635828,7,1260856829820,31,5,1,5891003143581,0,2]) ++ ([23,49209544785,15,1576071037275,47,5,1,334898025369,0,1,15,29356596628335,63,6,1,19683817914,0,2,47,1891285244730,31,35227915954002,69,3,1,6216059259993,0,1,5,29525726871,71,4,1,6206217351036,0,2,69,39367635828,7,39367635828,79,5,1,6196375442079,0,2,71,49209544785] ++ ([15,49209544785,85,4,1,5900845052538,0,2,69,1260856829820,21,39367635828,87,5,1,5891003143581,0,3,85,49209544785,71,1576071037275,23,49209544785,95,6,1,5881161234624,0,3,87,59051453742,79,1891285244730,31,59051453742,111,6,1,325056116412,0,2,79,35227915954002,47,59051453742,127,7] ++ [1,9841908957,0,3,111,2206499452185,95,41099235279669,63,68893362699,239,7,1,315214207455,0,1,111,68893362699,255,8,1,0,0,2,239,2521713659640,127,78735271656])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255],23,255,-20105662444698,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2578735271655,0,16826530736154,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩] [⟨1,2568893362698,0,16816688827197,[(0, 9841908957)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2568893362698,0,16816688827197,[(0, 9841908957)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,2559051453741,0,16797005009283,[(2, 19683817914),(1, 19683817914)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6225901168950,0,31464403870119,[(1, -7314015612504)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6216059259993,0,31434878143248,[(5, 29525726871),(3, -10971023418756)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2549209544784,0,16767479282412,[(3, 29525726871)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6206217351036,0,31395510507420,[(11, -14628031225008),(7, 39367635828)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5910686961495,0,35464121768970,[(5, 945642622365)],[21,23,31,63,85,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5900845052538,0,35424754133142,[(21, 39367635828),(7, 1260856829820)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5891003143581,0,35375544588357,[(23, 49209544785),(15, 1576071037275)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,334898025369,0,2038913879085,[(15, 29356596628335)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,19683817914,0,147628634355,[(47, 1891285244730),(31, 35227915954002)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,6216059259993,0,37601727858456,[(5, 29525726871)],[69,71,79,85,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,6206217351036,0,37562360222628,[(69, 39367635828),(7, 39367635828)],[71,79,87,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6196375442079,0,37513150677843,[(71, 49209544785),(15, 49209544785)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,5900845052538,0,41286231549852,[(69, 1260856829820),(21, 39367635828)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5891003143581,0,41237022005067,[(85, 49209544785),(71, 1576071037275),(23, 49209544785)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5881161234624,0,41177970551325,[(87, 59051453742),(79, 1891285244730),(31, 59051453742)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,325056116412,0,2285234723841,[(79, 35227915954002),(47, 59051453742)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,9841908957,0,78735271656,[(111, 2206499452185),(95, 41099235279669),(63, 68893362699)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,315214207455,0,2521713659640,[(111, 68893362699)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 2521713659640),(127, 78735271656)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 70, 541756194581160),(21, 14, 31427781966684),(20, 56, 470615246166780),(19, 14, 30463274888898),(18, 28, -794321451744984),(17, 10, -274759094731530),(16, 2, -52544279481606),(15, 9, -274960396888521),(14, 4, -116697470572602),(13, 1, -27380310421374),(12, 14, 51839335783758),(11, 5, -11922829077309),(10, 9, -262745504948601),(9, 4, -112116886095132),(8, 1, -26464193525880),(7, 5, -158705812218984),(6, 2, -40093221981912),(5, 3, -89474630694540),(4, 1, -27409836148245),(3, 2, -40152273435654),(2, 1, -20095820535741),(1, 1, -20095820535741),(0, 1, -20105662444698)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07101

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07101

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07101

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07101

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07101

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07101

namespace NOTTKernel.R07101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07101
