import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003070274048,[],[[857305071915200000,0,5,6],[71347464042400000000,25,7,20,173],[3837842560000000,1,0],[3837842560000000,1,1],[3837842560000000,1,2],[3837842560000000,1,3],[3837842560000000,1,4],[3837842560000000,1,5],[3837842560000000,1,6],[3837842560000000,1,7]]⟩
def wire : List Int := (([8,1,-15221930120241,19,0,0,0,1430019554896,0,0,1,1,1,1429635770640,0,1,0,383784256,2,1,1,1429635770640,0,1,0,383784256,3,2,1,1429251986384,0,2,2,767568512,1,767568512,5,2,1,1429251986384,0,1,1,767568512,7,3,1,1428868202128] ++ [0,2,5,1151352768,3,1151352768,11,3,1,1428868202128,0,1,3,1151352768,15,4,1,1428484417872,0,2,11,1535137024,7,1535137024,21,3,1,1428868202128,0,1,5,1151352768,23,4,1,1428484417872,0,2,21,1535137024,7,1535137024,31,5,1,1428100633616,0,2]) ++ ([23,1918921280,15,1918921280,43,4,1,1428484417872,0,1,11,1535137024,47,5,1,1428100633616,0,2,43,1918921280,15,1918921280,63,6,1,1427716849360,0,2,47,2302705536,31,2302705536,87,5,1,1428100633616,0,1,23,8574969640432,95,6,1,1427716849360,0,2,87,2302705536] ++ [31,8575353424688,127,7,1,1427333065104,0,2,95,2686489792,63,2686489792,223,7,1,383784256,0,1,95,9991331455728,255,8,1,0,0,2,223,3070274048,127,11418664520832]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223,255],19,255,-15221930120241,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1430019554896,0,11429410480000,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223,255]⟩] [⟨1,1429635770640,0,11429026695744,[(0, 383784256)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,1429635770640,0,11429026695744,[(0, 383784256)],[2,3,7,11,15,23,31,43,47,63,87,95,127,223,255]⟩] [⟨3,1429251986384,0,11428259127232,[(2, 767568512),(1, 767568512)],[3,7,11,15,23,31,43,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1429251986384,0,11428259127232,[(1, 767568512)],[5,7,15,21,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1428868202128,0,11427107774464,[(5, 1151352768),(3, 1151352768)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1428868202128,0,11427107774464,[(3, 1151352768)],[11,15,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1428484417872,0,11425572637440,[(11, 1535137024),(7, 1535137024)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1428868202128,0,11427107774464,[(5, 1151352768)],[21,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1428484417872,0,11425572637440,[(21, 1535137024),(7, 1535137024)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1428100633616,0,11423653716160,[(23, 1918921280),(15, 1918921280)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,1428484417872,0,11425572637440,[(11, 1535137024)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1428100633616,0,11423653716160,[(43, 1918921280),(15, 1918921280)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1427716849360,0,11421351010624,[(47, 2302705536),(31, 2302705536)],[63,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1428100633616,0,9996704435312,[(23, 8574969640432)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1427716849360,0,9994401729776,[(87, 2302705536),(31, 8575353424688)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1427333065104,0,11418664520832,[(95, 2686489792),(63, 2686489792)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,383784256,0,3070274048,[(95, 9991331455728)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 3070274048),(127, 11418664520832)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(18, 42, 45063153156806),(17, 13, 43556649812195),(16, 29, -329674681322141),(15, 13, -86330659112269),(14, 4, -26572490548996),(13, 16, -243421930413840),(12, 7, -106513213494807),(11, 2, -30436184555362),(10, 9, -136945560207609),(9, 4, -60872369110724),(8, 1, -15219627414705),(7, 5, -76090461388405),(6, 2, -30439254829410),(5, 3, -45658882244115),(4, 1, -15220778767473),(3, 2, -30441557534946),(2, 1, -15221546335985),(1, 1, -15221546335985),(0, 1, -15221930120241)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,35,[]⟩]
def batchB002 : List Choice := [⟨3,18,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07044

namespace NOTTKernel.R07044
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07044
