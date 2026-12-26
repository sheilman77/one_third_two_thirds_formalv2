import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087734342176,[],[[35801931192130000,7,5,6],[25109667927720000000,1,7],[2500000000000000000000,5,6,7],[1419806880787000,28,4,6,3],[109667927720000000,1,0],[109667927720000000,1,1],[109667927720000000,1,2],[109667927720000000,1,3],[109667927720000000,1,4],[109667927720000000,1,5],[109667927720000000,1,6]]⟩
def wire : List Int := (([8,7,-20038159221320,22,0,0,0,2587734342175,0,0,1,1,0,2576767549403,0,1,0,10966792772,2,1,0,2576767549403,0,1,0,10966792772,3,2,1,2565800756631,0,2,2,21933585544,1,21933585544,5,2,1,5955657756412,0,1,1,-6757780414018,7,3,1,5944690963640] ++ [0,2,5,32900378316,3,-10136670621027,15,4,1,5933724170868,0,1,7,43867171088,23,4,1,4513917290081,0,1,7,5723094694236,31,5,1,4502950497309,0,2,23,54833963860,15,7153868367795,47,5,1,1452707259103,0,1,15,22405084558825,63,6,1,21933585544,0,2,47,8584642041354]) ++ ([31,26886101470590,69,3,1,5944690963640,0,1,5,32900378316,71,4,1,5933724170868,0,2,69,43867171088,7,43867171088,79,5,1,5922757378096,0,2,71,54833963860,15,54833963860,87,5,1,4502950497309,0,2,71,7153868367795,23,54833963860,95,6,1,4491983704537,0,3,87,65800756632] ++ ([79,8584642041354,31,65800756632,111,6,1,1441740466331,0,2,79,26886101470590,47,65800756632,127,7,1,10966792772,0,3,111,10015415714913,95,31367118382355,63,76767549404,207,6,1,5911790585324,0,1,79,65800756632,223,7,1,4481016911765,0,2,207,10015415714913,95,76767549404,239,7,1,1430773673559] ++ [0,2,207,31367118382355,111,76767549404,255,8,1,0,0,3,239,11446189388472,223,35848135294120,127,87734342176])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,207,223,239,255],22,255,-20038159221320,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2587734342175,0,21094325420136,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,2576767549403,0,21083358627364,[(0, 10966792772)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2576767549403,0,21083358627364,[(0, 10966792772)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2565800756631,0,21061425041820,[(2, 21933585544),(1, 21933585544)],[3,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5955657756412,0,31230996041163,[(1, -6757780414018)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5944690963640,0,31198095662847,[(5, 32900378316),(3, -10136670621027)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5933724170868,0,31154228491759,[(7, 43867171088)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4513917290081,0,27105437326030,[(7, 5723094694236)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4502950497309,0,27050603362170,[(23, 54833963860),(15, 7153868367795)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1452707259103,0,8749143932934,[(15, 22405084558825)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,21933585544,0,164501891580,[(47, 8584642041354),(31, 26886101470590)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5944690963640,0,37087952662627,[(5, 32900378316)],[69,71,79,87,95,111,127,207,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5933724170868,0,37044085491539,[(69, 43867171088),(7, 43867171088)],[71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,5922757378096,0,36989251527679,[(71, 54833963860),(15, 54833963860)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4502950497309,0,31520653481163,[(71, 7153868367795),(23, 54833963860)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4491983704537,0,31454852724531,[(87, 65800756632),(79, 8584642041354),(31, 65800756632)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1441740466331,0,10103150057089,[(79, 26886101470590),(47, 65800756632)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,10966792772,0,87734342176,[(111, 10015415714913),(95, 31367118382355),(63, 76767549404)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,5911790585324,0,42813307770827,[(79, 65800756632)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4481016911765,0,35848135294120,[(207, 10015415714913),(95, 76767549404)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1430773673559,0,11446189388472,[(207, 31367118382355),(111, 76767549404)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 11446189388472),(223, 35848135294120),(127, 87734342176)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 83, 898064071461564),(20, 17, -10756908780074),(19, 27, -557058361506628),(18, 7, -199672422007814),(17, 39, 299972829858138),(16, 10, -31421990942785),(15, 20, -429029200491285),(14, 7, -154699207119054),(13, 7, -200133027304238),(12, 4, -113612535172210),(11, 1, -26752072464250),(10, 9, 32236588551342),(9, 3, -19689076202573),(8, 6, -135144870193687),(7, 3, -69866647309604),(6, 3, -86904329879048),(5, 3, -87035931392312),(4, 1, -26784972842566),(3, 2, -40010517686008),(2, 1, -20027192428548),(1, 1, -20027192428548),(0, 1, -20038159221320)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10210

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10210

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10210

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10210

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10210

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10210

namespace NOTTKernel.R10210
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10210
