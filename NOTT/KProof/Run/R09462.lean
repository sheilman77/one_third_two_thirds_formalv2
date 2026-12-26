import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[45061835112010000,7,6,7],[2500000000000000000000,5,7,8],[493816488799000,28,5,7,5],[25000000000000000000,32,8,100,953,9530,5],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-22228084810901,25,0,0,0,2590909090908,0,0,1,1,0,2580808080807,0,1,0,10101010101,2,1,0,2580808080807,0,1,0,10101010101,3,2,1,2570707070706,0,2,2,20202020202,1,20202020202,5,2,1,2570707070706,0,1,1,20202020202,7,3,1,2560606060605] ++ [0,2,5,30303030303,3,30303030303,11,3,1,2560606060605,0,1,3,30303030303,15,4,1,6170516962214,0,2,11,-14439643606436,7,-14439643606436,21,3,1,2560606060605,0,1,5,30303030303,23,4,1,2550505050504,0,2,21,40404040404,7,40404040404,31,5,1,6160415952113,0,2]) ++ ([23,-18049554508045,15,50505050505,47,5,1,5666599463314,0,1,15,2519587494500,63,6,1,5656498453213,0,2,47,60606060606,31,3023504993400,95,6,1,524119519102,0,1,31,33817778598066,127,7,1,20202020202,0,2,95,3527422492300,63,39454075031077,143,5,1,6160415952113,0,1,15,50505050505] ++ ([159,6,1,6150314942012,0,2,143,60606060606,31,60606060606,175,6,1,5656498453213,0,2,143,3023504993400,47,60606060606,191,7,1,5646397443112,0,3,175,70707070707,159,3527422492300,63,70707070707,223,7,1,514018509001,0,2,159,39454075031077,95,70707070707,255,8,1,10101010101,0,3] ++ [223,4031339991200,191,45090371464088,127,80808080808,415,7,1,6140213931911,0,1,159,70707070707,447,8,1,5636296433011,0,2,415,4031339991200,191,80808080808,479,8,1,503917498900,0,2,415,45090371464088,223,80808080808,511,9,1,0,0,3,479,4535257490100,447,50726667897099,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511],25,511,-22228084810901,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2590909090908,0,19568373855048,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨1,2580808080807,0,19558272844947,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2580808080807,0,19558272844947,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,2570707070706,0,19538070824745,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2570707070706,0,19538070824745,[(1, 20202020202)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2560606060605,0,19507767794442,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2560606060605,0,23127779706152,[(3, 30303030303)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6170516962214,0,37567423312588,[(11, -14439643606436),(7, -14439643606436)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2560606060605,0,19507767794442,[(5, 30303030303)],[21,23,31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2550505050504,0,19467363754038,[(21, 40404040404),(7, 40404040404)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6160415952113,0,37516918262083,[(23, -18049554508045),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5666599463314,0,39686398263400,[(15, 2519587494500)],[47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5656498453213,0,39625792202794,[(47, 60606060606),(31, 3023504993400)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,524119519102,0,3699139664017,[(31, 33817778598066)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,20202020202,0,171717171717,[(95, 3527422492300),(63, 39454075031077)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6160415952113,0,43636930173792,[(15, 50505050505)],[143,159,175,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6150314942012,0,43576324113186,[(143, 60606060606),(31, 60606060606)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,5656498453213,0,45251987625704,[(143, 3023504993400),(47, 60606060606)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5646397443112,0,45181280554997,[(175, 70707070707),(159, 3527422492300),(63, 70707070707)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,514018509001,0,4122249082109,[(159, 39454075031077),(95, 70707070707)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,10101010101,0,90909090909,[(223, 4031339991200),(191, 45090371464088),(127, 80808080808)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨21,6140213931911,0,49625628954188,[(159, 70707070707)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5636296433011,0,50726667897099,[(415, 4031339991200),(191, 80808080808)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,503917498900,0,4535257490100,[(415, 45090371464088),(223, 80808080808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 4535257490100),(447, 50726667897099),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(24, 173, 1703334107051177),(23, 37, 97129093225835),(22, 52, -1763481067687124),(21, 14, -524434306095622),(20, 84, 556458460093262),(19, 23, -11560387034359),(18, 38, -1298556228539006),(17, 10, -337800205572255),(16, 14, -525424205085520),(15, 5, -182783086531130),(14, 23, 58561554375099),(13, 9, -39129596020280),(12, 14, -486412702470399),(11, 5, -170437674311155),(10, 9, -343489603402874),(9, 4, -88508298839564),(8, 1, -22167478750295),(7, 5, -183035611783655),(6, 2, -44334957500590),(5, 3, -66502436250885),(4, 1, -22197781780598),(3, 2, -44395563561196),(2, 1, -22217983800800),(1, 1, -22217983800800),(0, 1, -22228084810901)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09462

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09462

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09462

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09462

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09462

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09462

namespace NOTTKernel.R09462
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09462
