import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071803493968,[],[[1797348038677000000000,5,6,7],[5000000000000000,12,4,6],[160132598066150000000,25,7,20,173],[89754367460000000,1,0],[89754367460000000,1,1],[89754367460000000,1,2],[89754367460000000,1,3],[89754367460000000,1,4],[89754367460000000,1,5],[89754367460000000,1,6],[89754367460000000,1,7]]⟩
def wire : List Int := (([8,1,-21300707950169,24,0,0,0,3274455455291,0,0,1,1,1,3265480018545,0,1,0,8975436746,2,1,1,3265480018545,0,1,0,8975436746,3,2,1,3256504581799,0,2,2,17950873492,1,17950873492,5,2,1,5053852620476,0,1,1,-3576745203862,7,3,1,5044877183730] ++ [0,2,5,26926310238,3,-5365117805793,11,3,1,3247529145053,0,1,3,26926310238,15,4,1,5035901746984,0,2,11,-7153490407724,7,35901746984,21,3,1,44877183730,0,1,5,15026926310238,23,4,1,35901746984,0,2,21,35901746984,7,20035901746984,31,5,1,26926310238,0,2]) ++ ([23,44877183730,15,25044877183730,43,4,1,3238553708307,0,1,11,35901746984,47,5,1,5026926310238,0,2,43,-8941863009655,15,44877183730,63,6,1,17950873492,0,2,47,30053852620476,31,53852620476,69,3,1,6450181106376,0,1,5,-4188985457700,71,4,1,6441205669630,0,2,69,35901746984] ++ ([7,-5585313943600,79,5,1,6432230232884,0,2,71,44877183730,15,-6981642429500,85,4,1,1441205669630,0,2,69,20035901746984,21,-5585313943600,87,5,1,1432230232884,0,3,85,44877183730,71,25044877183730,23,-6981642429500,95,6,1,1423254796138,0,3,87,53852620476,79,30053852620476,31,-8377970915400,111,6] ++ [1,6423254796138,0,2,79,53852620476,47,-8377970915400,127,7,1,1414279359392,0,3,111,35062828057222,95,62828057222,63,-9774299401300,239,7,1,5008975436746,0,1,111,9899955515744,255,8,1,0,0,2,239,40071803493968,127,11314234875136])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239,255],24,255,-21300707950169,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3274455455291,0,13133723568148,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239,255]⟩] [⟨1,3265480018545,0,13124748131402,[(0, 8975436746)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,3265480018545,0,16327400092725,[(0, 8975436746)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,3256504581799,0,16309449219233,[(2, 17950873492),(1, 17950873492)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5053852620476,0,16701493335264,[(1, -3576745203862)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5044877183730,0,21674567025026,[(5, 26926310238),(3, -5365117805793)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3247529145053,0,19485174870318,[(3, 26926310238)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5035901746984,0,26638665278042,[(11, -7153490407724),(7, 35901746984)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,44877183730,0,1674567025026,[(5, 15026926310238)],[21,23,31,63,85,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,35901746984,0,1638665278042,[(21, 35901746984),(7, 20035901746984)],[23,31,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,26926310238,0,1593788094312,[(23, 44877183730),(15, 25044877183730)],[31,63,95,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,3238553708307,0,22651925084657,[(11, 35901746984)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5026926310238,0,31593788094312,[(43, -8941863009655),(15, 44877183730)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,17950873492,0,1539935473836,[(47, 30053852620476),(31, 53852620476)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6450181106376,0,31511694483548,[(5, -4188985457700)],[69,71,79,85,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6441205669630,0,36475792736564,[(69, 35901746984),(7, -5585313943600)],[71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6432230232884,0,41430915552834,[(71, 44877183730),(15, -6981642429500)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,1441205669630,0,11475792736564,[(69, 20035901746984),(21, -5585313943600)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1432230232884,0,11430915552834,[(85, 44877183730),(71, 25044877183730),(23, -6981642429500)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1423254796138,0,11377062932358,[(87, 53852620476),(79, 30053852620476),(31, -8377970915400)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6423254796138,0,46377062932358,[(79, 53852620476),(47, -8377970915400)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1414279359392,0,11314234875136,[(111, 35062828057222),(95, 62828057222),(63, -9774299401300)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨22,5008975436746,0,40071803493968,[(111, 9899955515744)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 40071803493968),(127, 11314234875136)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(23, 76, 531672951827428),(22, 16, -388093311872320),(21, 60, -400236684711900),(20, 16, -546492600124224),(19, 28, -238862050217392),(18, 10, -103819881669170),(17, 2, -24448426778648),(16, 9, -293437893502253),(15, 4, -123896853557296),(14, 1, -29057463174985),(13, 16, -21257678467252),(12, 7, -194893583798455),(11, 2, -42421907165418),(10, 9, -37225736596413),(9, 4, -27817294717606),(8, 1, -9841551407047),(7, 5, -134812336532377),(6, 2, -42493710659386),(5, 3, -78119350298495),(4, 1, -24868477717285),(3, 2, -42547563279862),(2, 1, -21291732513423),(1, 1, -21291732513423),(0, 1, -21300707950169)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,41,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩]
def batchB003 : List Choice := [⟨5,43,[]⟩,⟨7,12,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB007 : List Choice := [⟨21,42,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB007))
end NOTTKernel.R06992

namespace NOTTKernel.R06992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06992
