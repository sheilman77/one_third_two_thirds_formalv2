import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,9],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005652491841,[],[[803029045557100000,0,2,3],[53012688704700000,4,1,2],[5301268870470000,7,2,3],[5308334485270000000,1,7],[3793288832890000,7,6,7],[7065614800000000,1,0],[7065614800000000,1,1],[7065614800000000,1,2],[7065614800000000,1,3],[7065614800000000,1,4],[7065614800000000,1,5],[7065614800000000,1,6]]⟩
def wire : List Int := (([8,6,-7086653457323,21,0,0,0,574372616261,0,0,1,1,0,744022329935,0,1,0,-169649713674,2,1,1,4945930357,0,1,0,569426685904,3,2,1,174595644031,0,2,2,-339299427348,1,1138853371808,5,2,1,572959493303,0,1,1,342125673264,7,3,1,3532807399] ++ [0,2,5,1708280057712,3,513188509896,9,2,1,1367724849444,0,1,1,6782885416553,11,3,1,798298163540,0,2,9,1708280057712,3,6159182897044,13,3,1,1196662012812,0,2,9,513188509896,5,-1871107558527,15,4,1,627235326908,0,3,13,2277706743616,11,684251346528,7,-2494810078036,23,4]) ++ ([1,2826245919,0,1,7,2826245920,31,5,1,626528765428,0,2,23,-3118512597545,15,3532807400,63,6,1,625822203948,0,1,31,4239368880,127,7,1,151504565238,0,1,63,3320223470970,137,3,1,1216220284206,0,1,9,454513695714,139,4,1,646793598302,0,2,137,2277706743616] ++ ([11,606018260952,141,4,1,1045157447574,0,2,137,684251346528,13,606018260952,143,5,1,475730761670,0,3,141,2847133429520,139,855314183160,15,757522826190,159,6,1,475024200190,0,2,143,4239368880,31,909027391428,191,7,1,474317638710,0,2,159,4945930360,63,1060531956666,255,8,1,0] ++ [0,2,191,3794541109680,127,1212036521904])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,137,139,141,143,159,191,255],21,255,-7086653457323,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,574372616261,0,2164128778581,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,137,139,141,143,159,191,255]⟩] [⟨1,744022329935,0,3072854891833,[(0, -169649713674)],[1,3,5,7,9,11,13,15,23,31,63,127,137,139,141,143,159,191,255]⟩]) (HAppend.hAppend [⟨2,4945930357,0,1594702092677,[(0, 569426685904)],[2,3,7,11,15,23,31,63,127,139,143,159,191,255]⟩] [⟨3,174595644031,0,1934001520025,[(2, -339299427348),(1, 1138853371808)],[3,7,11,15,23,31,63,127,139,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,572959493303,0,3129093067841,[(1, 342125673264)],[5,7,13,15,23,31,63,127,141,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3532807399,0,1420813010129,[(5, 1708280057712),(3, 513188509896)],[7,15,23,31,63,127,143,159,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1367724849444,0,6932563573394,[(1, 6782885416553)],[9,11,13,15,31,63,127,137,139,141,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,798298163540,0,5224283515682,[(9, 1708280057712),(3, 6159182897044)],[11,15,31,63,127,139,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1196662012812,0,6817738912770,[(9, 513188509896),(5, -1871107558527)],[13,15,31,63,127,141,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,627235326908,0,4540032169154,[(13, 2277706743616),(11, 684251346528),(7, -2494810078036)],[15,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2826245919,0,1417986764209,[(7, 2826245920)],[23,31,63,127,159,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,626528765428,0,4536499361754,[(23, -3118512597545),(15, 3532807400)],[31,63,127,159,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,625822203948,0,4532259992874,[(31, 4239368880)],[63,127,191,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,151504565238,0,1212036521904,[(63, 3320223470970)],[127,255]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨14,1216220284206,0,6936747335696,[(9, 454513695714)],[137,139,141,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,646793598302,0,4659040592080,[(137, 2277706743616),(11, 606018260952)],[139,143,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1045157447574,0,6650859838440,[(137, 684251346528),(13, 606018260952)],[141,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,475730761670,0,3803726408920,[(141, 2847133429520),(139, 855314183160),(15, 757522826190)],[143,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,475024200190,0,3799487040040,[(143, 4239368880),(31, 909027391428)],[159,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,474317638710,0,3794541109680,[(159, 4945930360),(63, 1060531956666)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 3794541109680),(127, 1212036521904)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,137,139,141,143,159,191]⟩
def initial : Sparse.Cells := [(20, 48, 43813339004364),(19, 37, -93817860692345),(18, 26, -52990625121966),(17, 15, -10385202620129),(16, 3, -6868130491106),(15, 4, 4656109567142),(14, 1, -18904058730),(13, 11, -16099223102395),(12, 11, -52621681283065),(11, 11, -52668314340745),(10, 3, -17145017680425),(9, 8, -26196021326885),(8, 2, -8745514300808),(7, 3, 579252099400),(6, 1, -473417754444),(5, 3, -17153496418185),(4, 1, -6914177497733),(3, 2, -12973975997956),(2, 1, -6517226771419),(1, 1, -7256303170997),(0, 1, -7086653457323)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[]⟩,⟨3,28,[]⟩]
def batchB002 : List Choice := [⟨5,32,[31]⟩,⟨7,26,[1,15,25]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,7,[6]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06597

namespace NOTTKernel.R06597
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,9],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06597
