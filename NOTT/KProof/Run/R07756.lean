import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,239],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10069518685960,[],[[500000000000000000,3,4,5,4],[250000000000000000000,26,8,20,177],[77242984400000000,1,0],[77242984400000000,1,1],[77242984400000000,1,2],[77242984400000000,1,3],[77242984400000000,1,4],[77242984400000000,1,5],[77242984400000000,1,6],[77242984400000000,1,7],[77242984400000000,1,8]]⟩
def wire : List Int := (([9,1,-42484138852776,21,0,0,0,5069518685960,0,0,1,1,1,5061794387520,0,1,0,7724298440,2,1,1,5061794387520,0,1,0,7724298440,3,2,1,5054070089080,0,2,2,15448596880,1,15448596880,5,2,1,5054070089080,0,1,1,15448596880,7,3,1,5511345790640] ++ [0,2,5,-1371827104680,3,-1371827104680,15,4,1,5503621492200,0,1,7,30897193760,23,4,1,38621492200,0,1,7,21890897193760,31,5,1,30897193760,0,2,23,38621492200,15,27363621492200,47,5,1,10495897193760,0,1,15,-24961378507800,63,6,1,5023172895320,0,2,47,32836345790640]) ++ ([31,-29953654209360,79,5,1,5495897193760,0,1,15,38621492200,95,6,1,23172895320,0,2,79,32836345790640,31,46345790640,111,6,1,10488172895320,0,2,79,-29953654209360,47,46345790640,127,7,1,5015448596880,0,3,111,38309070089080,95,-34945929910920,63,54070089080,175,6,1,10488172895320,0,1] ++ ([47,46345790640,191,7,1,5015448596880,0,2,175,38309070089080,63,54070089080,239,7,1,10480448596880,0,2,175,54070089080,111,54070089080,255,8,1,5007724298440,0,3,239,43781794387520,191,61794387520,127,61794387520,495,8,1,5472724298440,0,1,239,40061794387520,511,9,1,0,0,2] ++ [495,49254518685960,255,45069518685960])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511],21,511,-42484138852776,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5069518685960,0,30812593429800,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] [⟨1,5061794387520,0,30804869131360,[(0, 7724298440)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,5061794387520,0,30804869131360,[(0, 7724298440)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] [⟨3,5054070089080,0,30789420534480,[(2, 15448596880),(1, 15448596880)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5054070089080,0,30789420534480,[(1, 15448596880)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5511345790640,0,32161247639160,[(5, -1371827104680),(3, -1371827104680)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5503621492200,0,37595350445400,[(7, 30897193760)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,38621492200,0,10270350445400,[(7, 21890897193760)],[23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,30897193760,0,10231728953200,[(23, 38621492200),(15, 27363621492200)],[31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,10495897193760,0,78021728953200,[(15, -24961378507800)],[47,63,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5023172895320,0,45185383162560,[(47, 32836345790640),(31, -29953654209360)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5495897193760,0,43021728953200,[(15, 38621492200)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,23172895320,0,10185383162560,[(79, 32836345790640),(31, 46345790640)],[95,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,10488172895320,0,83440383162560,[(79, -29953654209360),(47, 46345790640)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5015448596880,0,45131313073480,[(111, 38309070089080),(95, -34945929910920),(63, 54070089080)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,10488172895320,0,83440383162560,[(47, 46345790640)],[175,191,239,255,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5015448596880,0,45131313073480,[(175, 38309070089080),(63, 54070089080)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,10480448596880,0,88851313073480,[(175, 54070089080),(111, 54070089080)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5007724298440,0,45069518685960,[(239, 43781794387520),(191, 61794387520),(127, 61794387520)],[255,511]⟩] (List.replicate 239 (default : Site))) (HAppend.hAppend [⟨19,5472724298440,0,49254518685960,[(239, 40061794387520)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(495, 49254518685960),(255, 45069518685960)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(20, 54, 407511547159296),(19, 9, -272409576980424),(18, 45, -1791497884902120),(17, 9, -632965726468104),(16, 12, -493264301957472),(15, 3, -206150785756608),(14, 24, -1061528603914944),(13, 6, -427301571513216),(12, 9, -147527357269824),(11, 3, -131289823128528),(10, 9, -402527357269824),(9, 3, -206289823128528),(8, 6, -115024646257056),(7, 3, -65825687605128),(6, 3, -131405687605128),(5, 3, -131498379186408),(4, 1, -42460965957456),(3, 2, -84921931914912),(2, 1, -42476414554336),(1, 1, -42476414554336),(0, 1, -42484138852776)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,70,[]⟩]
def batchB001 : List Choice := [⟨2,57,[]⟩]
def batchB002 : List Choice := [⟨3,46,[]⟩,⟨5,46,[]⟩]
def batchB004 : List Choice := [⟨7,30,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07756

namespace NOTTKernel.R07756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,239],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07756
