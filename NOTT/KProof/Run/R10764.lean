import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077325411969,[],[[50000000000000000,7,6,7],[1458416666667000000000,5,7,8],[17707916666665000000,32,8,200,1849,9245,3],[85917124410000000,1,0],[85917124410000000,1,1],[85917124410000000,1,2],[85917124410000000,1,3],[85917124410000000,1,4],[85917124410000000,1,5],[85917124410000000,1,6],[85917124410000000,1,7],[85917124410000000,1,8]]⟩
def wire : List Int := ([9,7,-30526477546864,14,0,0,0,3618908745302,0,0,1,1,0,3610317032861,0,1,0,8591712441,2,1,0,3610317032861,0,1,0,8591712441,3,2,1,3601725320420,0,2,2,17183424882,1,17183424882,5,2,1,3601725320420,0,1,1,17183424882,7,3,1,3593133607979] ++ ([0,2,5,25775137323,3,25775137323,15,4,1,3584541895538,0,1,7,34366849764,31,5,1,6277116849764,0,1,15,-13462874771130,63,6,1,6268525137323,0,1,31,51550274646,127,7,1,17183424882,0,1,63,43759391987087,159,6,1,8351691803989,0,1,31,-12447449725350,191,7] ++ [1,8343100091548,0,2,159,60141987087,63,-14522024679575,255,8,1,2091758379107,0,2,191,50010733699528,127,-16596599633800,511,9,1,0,0,1,255,18825825411963]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,511],14,511,-30526477546864,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3618908745302,0,32663210393176,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,511]⟩] (HAppend.hAppend [⟨1,3610317032861,0,32654618680735,[(0, 8591712441)],[1,3,5,7,15,31,63,127,159,191,255,511]⟩] [⟨2,3610317032861,0,32654618680735,[(0, 8591712441)],[2,3,7,15,31,63,127,159,191,255,511]⟩])) (HAppend.hAppend [⟨3,3601725320420,0,32637435255853,[(2, 17183424882),(1, 17183424882)],[3,7,15,31,63,127,159,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3601725320420,0,32637435255853,[(1, 17183424882)],[5,7,15,31,63,127,159,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3593133607979,0,32611660118530,[(5, 25775137323),(3, 25775137323)],[7,15,31,63,127,159,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3584541895538,0,32577293268766,[(7, 34366849764)],[15,31,63,127,159,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6277116849764,0,46040168039896,[(15, -13462874771130)],[31,63,127,159,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6268525137323,0,45988617765250,[(31, 51550274646)],[63,127,191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨9,17183424882,0,2229225778163,[(63, 43759391987087)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,8351691803989,0,68896701098578,[(31, -12447449725350)],[159,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,8343100091548,0,68836559111491,[(159, 60141987087),(63, -14522024679575)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨12,2091758379107,0,18825825411963,[(191, 50010733699528),(127, -16596599633800)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨13,0,0,0,[(255, 18825825411963)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,159,191,255]⟩
def initial : Sparse.Cells := [(13, 9, 75435595616802),(12, 9, -93996833090865),(11, 6, -343993957591080),(10, 3, -169052654756802),(9, 3, -277478795553),(8, 3, -131555654756814),(7, 3, -131710305580752),(6, 3, -91321681267362),(5, 3, -91424781816654),(4, 1, -30500702409541),(3, 2, -61001404819082),(2, 1, -30517885834423),(1, 1, -30517885834423),(0, 1, -30526477546864)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10764

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10764

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10764

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10764

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10764

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10764

namespace NOTTKernel.R10764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10764
