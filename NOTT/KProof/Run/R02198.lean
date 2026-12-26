import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001029987743,[],[[221278313696500000,0,2,3],[213967019809700000,0,3,4],[335013536526500000,0,4,5],[207937589366700000,0,5,6],[2181825471130000000,1,6],[1471411060000000,1,0],[1471411060000000,1,1],[1471411060000000,1,2],[1471411060000000,1,3],[1471411060000000,1,4],[1471411060000000,1,5]]⟩
def wire : List Int := (([7,2,-5092538323533,25,0,0,0,219065393749,0,0,1,1,0,218918252643,0,1,0,147141106,2,1,1,218918252643,0,1,0,147141106,3,2,1,218771111537,0,2,2,294282212,1,294282212,5,2,1,218771111537,0,1,1,294282212,7,3,1,218623970431] ++ ([0,2,5,441423318,3,441423318,9,2,1,218771111537,0,1,1,2213077419177,11,3,1,218623970431,0,2,9,441423318,3,2213224560283,13,3,1,218623970431,0,2,9,441423318,5,441423318,15,4,1,218476829325,0,3,13,588564424,11,588564424,7,588564424,19,3] ++ [1,218623970431,0,1,3,2140111621415,23,4,1,218476829325,0,2,19,588564424,7,2140258762521,27,4,1,218476829325,0,2,19,2213371701389,11,588564424,31,5,1,218329688219,0,3,27,735705530,23,735705530,15,735705530,34,2,1,218771111537,0,1,2,3350429647477,35,3])) ++ ([1,218623970431,0,2,34,441423318,3,3350576788583,39,4,1,218476829325,0,2,35,588564424,7,3350723929689,43,4,1,218476829325,0,2,35,2213371701389,11,3350723929689,47,5,1,218329688219,0,3,43,735705530,39,735705530,15,3350871070795,51,4,1,218476829325,0,2,35,2140258762521] ++ ([19,588564424,55,5,1,218329688219,0,3,51,735705530,39,2140405903627,23,735705530,59,5,1,218329688219,0,3,51,2213518842495,43,735705530,27,735705530,63,6,1,218182547113,0,4,59,882846636,55,882846636,47,882846636,31,882846636,95,6,1,147141106,0,1,31,3388471176345] ++ [127,7,1,0,0,2,95,1029987742,63,1527277829791])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95,127],25,127,-5092538323533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,219065393749,0,1530367793017,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95,127]⟩] [⟨1,218918252643,0,1530220651911,[(0, 147141106)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,218918252643,0,1530220651911,[(0, 147141106)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,218771111537,0,1529926369699,[(2, 294282212),(1, 294282212)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,218771111537,0,1529926369699,[(1, 294282212)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,218623970431,0,1529484946381,[(5, 441423318),(3, 441423318)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,218771111537,0,1529926369699,[(1, 2213077419177)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,218623970431,0,1529484946381,[(9, 441423318),(3, 2213224560283)],[11,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,218623970431,0,1529484946381,[(9, 441423318),(5, 441423318)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,218476829325,0,1528896381957,[(13, 588564424),(11, 588564424),(7, 588564424)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,218623970431,0,1529484946381,[(3, 2140111621415)],[19,23,27,31,51,55,59,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,218476829325,0,1528896381957,[(19, 588564424),(7, 2140258762521)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,218476829325,0,1528896381957,[(19, 2213371701389),(11, 588564424)],[27,31,59,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,218329688219,0,1528160676427,[(27, 735705530),(23, 735705530),(15, 735705530)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,218771111537,0,1529926369699,[(2, 3350429647477)],[34,35,39,43,47,51,55,59,63,127]⟩] [⟨15,218623970431,0,1529484946381,[(34, 441423318),(3, 3350576788583)],[35,39,43,47,51,55,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,218476829325,0,1528896381957,[(35, 588564424),(7, 3350723929689)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,218476829325,0,1528896381957,[(35, 2213371701389),(11, 3350723929689)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,218329688219,0,1528160676427,[(43, 735705530),(39, 735705530),(15, 3350871070795)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,218476829325,0,1528896381957,[(35, 2140258762521),(19, 588564424)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,218329688219,0,1528160676427,[(51, 735705530),(39, 2140405903627),(23, 735705530)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,218329688219,0,1528160676427,[(51, 2213518842495),(43, 735705530),(27, 735705530)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,218182547113,0,1527277829791,[(59, 882846636),(55, 882846636),(47, 882846636),(31, 882846636)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,147141106,0,1029987742,[(31, 3388471176345)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(95, 1029987742),(63, 1527277829791)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(24, 88, 23868521328591),(23, 18, 4259259068600),(22, 70, -87318725604735),(21, 16, -911859445584),(20, 16, -17059357854151),(19, 5, -4706577476085),(18, 20, -12676085463910),(17, 6, 2831109538542),(16, 6, -10445589283248),(15, 3, -5224560334896),(14, 1, -1741961534950),(13, 18, -56733222105610),(12, 5, -10112078481346),(11, 5, -14756983571880),(10, 2, -5903970557600),(9, 8, -31877402751924),(8, 2, -7970527816829),(7, 3, -8636617019796),(6, 1, -2879313763250),(5, 3, -15274966430691),(4, 1, -5092096900215),(3, 2, -10184193800430),(2, 1, -5092391182427),(1, 1, -5092391182427),(0, 1, -5092538323533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,78,[1,37,51,59,74]⟩]
def batchB003 : List Choice := [⟨7,21,[20]⟩,⟨9,23,[]⟩,⟨11,12,[]⟩,⟨13,11,[8]⟩,⟨15,5,[4]⟩,⟨19,10,[]⟩]
def batchB009 : List Choice := [⟨23,8,[]⟩,⟨27,2,[]⟩,⟨31,3,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R02198

namespace NOTTKernel.R02198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02198
