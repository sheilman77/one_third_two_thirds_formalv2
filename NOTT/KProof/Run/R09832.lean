import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30073841487741,[],[[366546365017800000,3,1,2,1],[242721484982400000,4,1,2],[92912419170780000,7,5,6],[61019086859730000000,1,7],[3377206430022000000000,5,6,7],[165585054664800000,16],[178643012946000,28,4,6,3],[92301859680000000,1,0],[92301859680000000,1,1],[92301859680000000,1,2],[92301859680000000,1,3],[92301859680000000,1,4],[92301859680000000,1,5],[92301859680000000,1,6]]⟩
def wire : List Int := (([8,7,-21057075619633,22,0,0,0,3883886996073,0,0,1,1,0,3939710681107,0,1,0,-55823685034,2,1,0,21537100591,0,1,0,3862349895482,3,2,1,77360785625,0,2,2,-111647370068,1,7724699790964,5,2,1,5908626372096,0,1,1,-3937831381978,7,3,1,2046276476614] ++ [0,2,5,11587049686446,3,-5906747072967,13,3,1,7801064512944,0,1,5,-5677314422544,15,4,1,3938714617462,0,2,13,15449399581928,7,-7569752563392,19,3,1,14736385987,0,1,3,187873198914,23,4,1,1983652076976,0,2,19,-7875662763956,7,250497598552,31,5,1,3876090217824,0,2]) ++ ([23,-9462190704240,15,313121998190,45,4,1,3931127752433,0,1,13,15479747042044,47,5,1,68777856951,0,2,45,19311749477410,15,19349683802555,63,6,1,6153457313,0,2,47,375746397828,31,23219620563066,77,4,1,8703145140948,0,1,13,-3608322512016,79,5,1,4840795245466,0,2,77,19311749477410] ++ ([15,-4510403140020,95,6,1,4778170845828,0,2,79,375746397828,31,-5412483768024,109,5,1,4833208380437,0,2,77,19349683802555,45,-4510403140020,111,6,1,970858484955,0,3,109,23174099372892,79,23219620563066,47,-5412483768024,127,7,1,908234085317,0,3,111,438370797466,95,27089557323577,63,-6314564396028,239,7] ++ [1,62624399638,0,1,111,6357638597219,255,8,1,0,0,2,239,500995197104,127,7265872682536])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,239,255],22,255,-21057075619633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3883886996073,0,10771651105706,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,239,255]⟩] [⟨1,3939710681107,0,14745648371256,[(0, -55823685034)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,21537100591,0,6909301210224,[(0, 3862349895482)],[2,3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,77360785625,0,7020948580292,[(2, -111647370068),(1, 7724699790964)],[3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5908626372096,0,24694035609945,[(1, -3937831381978)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2046276476614,0,13106985923499,[(5, 11587049686446),(3, -5906747072967)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,7801064512944,0,36118551203790,[(5, -5677314422544)],[13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3938714617462,0,20676738486891,[(13, 15449399581928),(7, -7569752563392)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,14736385987,0,6833075381378,[(3, 187873198914)],[19,23,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1983652076976,0,14708738145334,[(19, -7875662763956),(7, 250497598552)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3876090217824,0,24170928849574,[(23, -9462190704240),(15, 313121998190)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,3931127752433,0,20638804161746,[(13, 15479747042044)],[45,47,63,109,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,68777856951,0,1327054684336,[(45, 19311749477410),(15, 19349683802555)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,6153457313,0,951308286508,[(47, 375746397828),(31, 23219620563066)],[63,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8703145140948,0,49382416969770,[(13, -3608322512016)],[77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,4840795245466,0,30078254357389,[(77, 19311749477410),(15, -4510403140020)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4778170845828,0,34355430006113,[(79, 375746397828),(31, -5412483768024)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨17,4833208380437,0,30032733167215,[(77, 19349683802555),(45, -4510403140020)],[109,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,970858484955,0,6858633794323,[(109, 23174099372892),(79, 23219620563066),(47, -5412483768024)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,908234085317,0,7265872682536,[(111, 438370797466),(95, 27089557323577),(63, -6314564396028)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,62624399638,0,500995197104,[(111, 6357638597219)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 500995197104),(127, 7265872682536)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,239]⟩
def initial : Sparse.Cells := [(21, 52, 133160469440814),(20, 12, 37406814835433),(19, 40, -200893195061307),(18, 12, -38884848331195),(17, 2, -34745385025815),(16, 14, -415168026794780),(15, 5, -127025881675367),(14, 1, -34336367621205),(13, 14, -42950670490610),(12, 5, -12497464351007),(11, 1, -15248298067145),(10, 9, -241308523196337),(9, 5, -101290406696405),(8, 2, -30318826210094),(7, 4, -93959650971492),(6, 1, -30728045109189),(5, 3, -55971747754055),(4, 1, -25050730686645),(3, 2, -30694572607922),(2, 1, -17194725724151),(1, 1, -21112899304667),(0, 1, -21057075619633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩,⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,4,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09832

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09832

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09832

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09832

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09832

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09832

namespace NOTTKernel.R09832
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09832
