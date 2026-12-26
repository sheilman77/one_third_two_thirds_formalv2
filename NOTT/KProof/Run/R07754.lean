import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,175],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061866260191,[],[[43732253582600000,4,4,5],[23473287110500000,3,6,7,6],[202589664722000000000,5,5,7],[4344016196261000,12,4,7],[239066936604350000000,26,8,20,177],[68740289100000000,1,0],[68740289100000000,1,1],[68740289100000000,1,2],[68740289100000000,1,3],[68740289100000000,1,4],[68740289100000000,1,5],[68740289100000000,1,6],[68740289100000000,1,7],[68740289100000000,1,8]]⟩
def wire : List Int := (([9,1,-32637524706351,23,0,0,0,4843204992274,0,0,1,1,1,4836330963364,0,1,0,6874028910,2,1,1,4836330963364,0,1,0,6874028910,3,2,1,4829456934454,0,2,2,13748057820,1,13748057820,5,2,1,4829456934454,0,1,1,13748057820,7,3,1,4854419986153] ++ [0,2,5,-74889155097,3,-74889155097,15,4,1,5103802859587,0,1,7,-997531493736,23,4,1,34370144548,0,1,7,19280199366420,31,5,1,283753017982,0,2,23,-1246914367170,15,24100249208025,47,5,1,5097234956451,0,1,15,32839515680,63,6,1,277185114846,0,2,47,28920299049630]) ++ ([31,39407418816,79,5,1,4840365802560,0,1,15,1317185285135,95,6,1,20315960955,0,2,79,28920299049630,31,1580622342162,111,6,1,4833797899424,0,2,79,39407418816,47,1580622342162,127,7,1,13748057819,0,3,111,33740348891235,95,45975321952,63,1844059399189,175,6,1,9871699659629,0,1] ++ ([47,-28646788219068,191,7,1,5051649818024,0,2,175,33740348891235,63,-33421252922246,239,7,1,9608262602602,0,2,175,1844059399189,111,-33421252922246,255,8,1,4788212760997,0,3,239,38560398732840,191,2107496456216,127,-38195717625424,431,7,1,5083486898632,0,1,175,33517489326979,447,8,1,263437057027,0,2] ++ [431,38560398732840,191,38305702087976,495,8,1,4820049841605,0,2,431,2107496456216,239,38305702087976,511,9,1,0,0,3,495,43380448574445,447,2370933513243,255,43093914848973])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511],23,511,-32637524706351,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4843204992274,0,24503812818546,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] [⟨1,4836330963364,0,24496938789636,[(0, 6874028910)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,4836330963364,0,24496938789636,[(0, 6874028910)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨3,4829456934454,0,24483190731816,[(2, 13748057820),(1, 13748057820)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4829456934454,0,24483190731816,[(1, 13748057820)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4854419986153,0,24558079886913,[(5, -74889155097),(3, -74889155097)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5103802859587,0,30625044095688,[(7, -997531493736)],[15,31,47,63,79,95,111,127,175,191,239,255,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,34370144548,0,5277880520493,[(7, 19280199366420)],[23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,283753017982,0,6524794887663,[(23, -1246914367170),(15, 24100249208025)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5097234956451,0,35662555672368,[(15, 32839515680)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,277185114846,0,6742256622738,[(47, 28920299049630),(31, 39407418816)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4840365802560,0,33864471595131,[(15, 1317185285135)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,20315960955,0,4944172545501,[(79, 28920299049630),(31, 1580622342162)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4833797899424,0,38638546114784,[(79, 39407418816),(47, 1580622342162)],[111,127,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,13748057819,0,4898197223549,[(111, 33740348891235),(95, 45975321952),(63, 1844059399189)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,9871699659629,0,74416984492454,[(47, -28646788219068)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5051649818024,0,40676635601219,[(175, 33740348891235),(63, -33421252922246)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,9608262602602,0,81654313581813,[(175, 1844059399189),(111, -33421252922246)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4788212760997,0,43093914848973,[(239, 38560398732840),(191, 2107496456216),(127, -38195717625424)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨19,5083486898632,0,40931332246083,[(175, 33517489326979)],[431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,263437057027,0,2370933513243,[(431, 38560398732840),(191, 38305702087976)],[447,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,4820049841605,0,43380448574445,[(431, 2107496456216),(239, 38305702087976)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(495, 43380448574445),(447, 2370933513243),(255, 43093914848973)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(22, 72, 473946205307469),(21, 12, -310414470950937),(20, 15, 15797375673381),(19, 3, -86357347934589),(18, 45, -1726792253210745),(17, 9, -575130931176780),(16, 12, -473194897646262),(15, 3, -186909815915526),(14, 24, -134102747447679),(13, 6, -193225775925345),(12, 9, -73614525255786),(11, 3, -97116413949957),(10, 9, -86714852104227),(9, 3, -100969451258322),(8, 6, -72742742507691),(7, 3, -40234777224894),(6, 3, -101067969805362),(5, 3, -98075375324154),(4, 1, -32616902619621),(3, 2, -65233805239242),(2, 1, -32630650677441),(1, 1, -32630650677441),(0, 1, -32637524706351)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,61,[]⟩]
def batchB002 : List Choice := [⟨3,60,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩]
def batchB004 : List Choice := [⟨7,61,[]⟩,⟨15,20,[]⟩]
def batchB006 : List Choice := [⟨23,60,[]⟩,⟨31,20,[]⟩,⟨47,2,[]⟩,⟨63,4,[]⟩,⟨79,4,[]⟩]
def batchB011 : List Choice := [⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB011)))
end NOTTKernel.R07754

namespace NOTTKernel.R07754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,175],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07754
