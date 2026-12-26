import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012173156016,[],[[1871822448181000,12,3,6],[3128177551819000,12,4,6],[250000000000000000000,25,7,20,173],[15216445020000000,1,0],[15216445020000000,1,1],[15216445020000000,1,2],[15216445020000000,1,3],[15216445020000000,1,4],[15216445020000000,1,5],[15216445020000000,1,6],[15216445020000000,1,7]]⟩
def wire : List Int := (([8,1,-34831102449672,22,0,0,0,5012173156016,0,0,1,1,1,5010651511514,0,1,0,1521644502,2,1,1,5010651511514,0,1,0,1521644502,3,2,1,5009129867012,0,2,2,3043289004,1,3043289004,5,2,1,5009129867012,0,1,1,3043289004,7,3,1,5007608222510] ++ [0,2,5,4564933506,3,4564933506,11,3,1,3135785774329,0,1,3,5620032278049,15,4,1,3134264129827,0,2,11,6086578008,7,7493376370732,21,3,1,1879430670691,0,1,5,9389097588963,23,4,1,1877909026189,0,2,21,6086578008,7,12518796785284,31,5,1,4564933506,0,2]) ++ ([23,9366720463415,15,15648495981605,39,4,1,5006086578008,0,1,7,6086578008,47,5,1,3132742485325,0,2,39,9366720463415,15,7608222510,55,5,1,1876387381687,0,2,39,15648495981605,23,7608222510,63,6,1,3043289004,0,3,55,11240064556098,47,18778195177926,31,9129867012,75,4,1,8134264129827] ++ ([0,1,11,-19993913421992,79,5,1,8132742485325,0,2,75,7608222510,15,-24992391777490,95,6,1,5003043289004,0,2,79,18778195177926,31,-29990870132988,111,6,1,8131220840823,0,2,79,9129867012,47,-29990870132988,127,7,1,5001521644502,0,3,111,21907894374247,95,10651511514,63,-34989348488486,239,7] ++ [1,3129699196321,0,1,111,35010651511514,255,8,1,0,0,2,239,25037593570568,127,40012173156016])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239,255],22,255,-34831102449672,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5012173156016,0,23798424098434,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] [⟨1,5010651511514,0,23796902453932,[(0, 1521644502)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5010651511514,0,26309612661208,[(0, 1521644502)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5009129867012,0,26306569372204,[(2, 3043289004),(1, 3043289004)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5009129867012,0,23793859164928,[(1, 3043289004)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5007608222510,0,26917471783241,[(5, 4564933506),(3, 4564933506)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3135785774329,0,20686537094155,[(3, 5620032278049)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3134264129827,0,20680450516147,[(11, 6086578008),(7, 7493376370732)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1879430670691,0,14404761575965,[(5, 9389097588963)],[21,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1877909026189,0,14398674997957,[(21, 6086578008),(7, 12518796785284)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4564933506,0,5031954534542,[(23, 9366720463415),(15, 15648495981605)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5006086578008,0,31911385205233,[(7, 6086578008)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3132742485325,0,23801019845456,[(39, 9366720463415),(15, 7608222510)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,1876387381687,0,16262889223628,[(39, 15648495981605),(23, 7608222510)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3043289004,0,5022824667530,[(55, 11240064556098),(47, 18778195177926),(31, 9129867012)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,8134264129827,0,58808628067966,[(11, -19993913421992)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,8132742485325,0,58801019845456,[(75, 7608222510),(15, -24992391777490)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,5003043289004,0,40022824667530,[(79, 18778195177926),(31, -29990870132988)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,8131220840823,0,60048245082082,[(79, 9129867012),(47, -29990870132988)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5001521644502,0,40012173156016,[(111, 21907894374247),(95, 10651511514),(63, -34989348488486)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,3129699196321,0,25037593570568,[(111, 35010651511514)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 25037593570568),(127, 40012173156016)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(21, 70, 76089519715384),(20, 15, -295133566507923),(19, 55, -2205010340916093),(18, 15, -820293339180633),(17, 16, -619222815605700),(16, 7, -363734205718650),(15, 2, -98400837320218),(14, 24, -254538662204025),(13, 7, -149812617920424),(12, 8, -216696081467163),(11, 3, -104447658013956),(10, 9, -117018144935640),(9, 4, -92340880741323),(8, 1, -25437439927203),(7, 5, -140386625956002),(6, 2, -58413010476234),(5, 3, -104465917747980),(4, 1, -34826537516166),(3, 2, -69653075032332),(2, 1, -34829580805170),(1, 1, -34829580805170),(0, 1, -34831102449672)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,41,[]⟩,⟨2,28,[]⟩]
def batchB002 : List Choice := [⟨3,37,[]⟩,⟨5,43,[]⟩]
def batchB004 : List Choice := [⟨7,28,[]⟩,⟨11,20,[]⟩,⟨15,12,[]⟩,⟨21,31,[]⟩]
def batchB008 : List Choice := [⟨23,14,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB008))
end NOTTKernel.R06928

namespace NOTTKernel.R06928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06928
