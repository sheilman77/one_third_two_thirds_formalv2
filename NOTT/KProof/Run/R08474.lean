import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003112187272,[],[[238076723576600000,0,3,4],[381925474366700000,0,4,5],[359460082857800000,0,5,6],[2057662153980000000,1,7],[3890234090000000,1,0],[3890234090000000,1,1],[3890234090000000,1,2],[3890234090000000,1,3],[3890234090000000,1,4],[3890234090000000,1,5],[3890234090000000,1,6]]⟩
def wire : List Int := (([8,7,-5209033575468,22,0,0,0,208489379261,0,0,1,1,0,208100355852,0,1,0,389023409,2,1,0,208100355852,0,1,0,389023409,3,2,1,207711332443,0,2,2,778046818,1,778046818,5,2,1,207711332443,0,1,1,778046818,7,3,1,207322309034] ++ [0,2,5,1167070227,3,1167070227,11,3,1,207322309034,0,1,3,1167070227,15,4,1,206933285625,0,2,11,1556093636,7,1556093636,21,3,1,207322309034,0,1,5,2381934305993,23,4,1,206933285625,0,2,21,1556093636,7,2382323329402,31,5,1,206544262216,0,2]) ++ ([23,1945117045,15,1945117045,39,4,1,206933285625,0,1,7,3820810837303,47,5,1,206544262216,0,2,39,1945117045,15,3821199860712,55,5,1,206544262216,0,2,39,2382712352811,23,1945117045,63,6,1,206155238807,0,3,55,2334140454,47,2334140454,31,2334140454,75,4,1,206933285625] ++ ([0,1,11,3596156922214,79,5,1,206544262216,0,2,75,1945117045,15,3596545945623,95,6,1,206155238807,0,2,79,2334140454,31,3596934969032,111,6,1,206155238807,0,2,79,3821588884121,47,2334140454,127,7,1,205766215398,0,3,111,2723163863,95,2723163863,63,2723163863,239,7] ++ [1,389023409,0,1,111,1440363507786,255,8,1,0,0,2,239,3112187272,127,1646129723184])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239,255],22,255,-5209033575468,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,208489379261,0,1657022378636,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] [⟨1,208100355852,0,1656633355227,[(0, 389023409)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,208100355852,0,1656633355227,[(0, 389023409)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,207711332443,0,1655855308409,[(2, 778046818),(1, 778046818)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,207711332443,0,1655855308409,[(1, 778046818)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,207322309034,0,1654688238182,[(5, 1167070227),(3, 1167070227)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,207322309034,0,1654688238182,[(3, 1167070227)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,206933285625,0,1653132144546,[(11, 1556093636),(7, 1556093636)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,207322309034,0,1654688238182,[(5, 2381934305993)],[21,23,31,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,206933285625,0,1653132144546,[(21, 1556093636),(7, 2382323329402)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,206544262216,0,1651187027501,[(23, 1945117045),(15, 1945117045)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,206933285625,0,1447754952557,[(7, 3820810837303)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,206544262216,0,1445809835512,[(39, 1945117045),(15, 3821199860712)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,206544262216,0,1651187027501,[(39, 2382712352811),(23, 1945117045)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,206155238807,0,1648852887047,[(55, 2334140454),(47, 2334140454),(31, 2334140454)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,206933285625,0,1653132144546,[(11, 3596156922214)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,206544262216,0,1651187027501,[(75, 1945117045),(15, 3596545945623)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,206155238807,0,1648852887047,[(79, 2334140454),(31, 3596934969032)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,206155238807,0,1443475695058,[(79, 3821588884121),(47, 2334140454)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,205766215398,0,1646129723184,[(111, 2723163863),(95, 2723163863),(63, 2723163863)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,389023409,0,3112187272,[(111, 1440363507786)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 3112187272),(127, 1646129723184)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(21, 70, 48417536226102),(20, 15, 26043518313656),(19, 55, -68209799671754),(18, 15, 4438065696866),(17, 16, -16177143141752),(16, 7, -11260181770285),(15, 2, -3221085025600),(14, 24, -56620496239333),(13, 7, -8299252688968),(12, 8, -11071547845328),(11, 3, -4157665793133),(10, 9, -37305715075933),(9, 4, -11297504422448),(8, 1, -2825932199248),(7, 5, -26025716706890),(6, 2, -10413398870028),(5, 3, -15620098305042),(4, 1, -5207866505241),(3, 2, -10415733010482),(2, 1, -5208644552059),(1, 1, -5208644552059),(0, 1, -5209033575468)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,91,[]⟩]
def batchB001 : List Choice := [⟨5,67,[]⟩]
def batchB002 : List Choice := [⟨7,36,[]⟩,⟨11,29,[]⟩,⟨15,12,[]⟩]
def batchB005 : List Choice := [⟨21,16,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08474

namespace NOTTKernel.R08474
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08474
