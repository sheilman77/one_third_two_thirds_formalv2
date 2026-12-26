import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000755688527,[],[[341919824616300000,0,1,2],[630715627936100000,0,2,3],[273645474475000000,27,8688],[944610660000000,1,0],[944610660000000,1,1],[944610660000000,1,2],[944610660000000,1,3],[944610660000000,1,4],[944610660000000,1,5],[944610660000000,1,6],[944610660000000,1,7]]⟩
def wire : List Int := ([8,6,-5627544732181,15,0,0,0,274401163003,-1641872846850,0,1,1,0,274306701937,-1641872846850,1,0,94461066,2,1,1,274306701937,0,1,0,94461066,3,2,1,274212240871,0,2,2,188922132,1,188922132,5,2,1,274212240871,-1641872846850,1,1,3419387168295,7,3,1,274117779805] ++ ([0,2,5,283383198,3,283383198,9,2,1,274212240871,-1641872846850,1,1,6307345201493,11,3,1,274117779805,0,2,9,283383198,3,6307439662559,13,3,1,274117779805,-1641872846850,2,9,3419481629361,5,283383198,15,4,1,274023318739,0,3,13,377844264,11,377844264,7,377844264,23,4] ++ [1,274023318739,0,1,7,377844264,31,5,1,273928857673,0,2,23,472305330,15,472305330,63,6,1,273834396607,0,1,31,566766396,127,7,1,273739935541,0,1,63,661227462,255,8,1,0,0,1,127,2189919484328]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,255],15,255,-5627544732181,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,274401163003,-1641872846850,2192564394176,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,255]⟩] (HAppend.hAppend [⟨1,274306701937,-1641872846850,2192469933110,[(0, 94461066)],[1,3,5,7,9,11,13,15,23,31,63,127,255]⟩] [⟨2,274306701937,0,2192469933110,[(0, 94461066)],[2,3,7,11,15,23,31,63,127,255]⟩])) (HAppend.hAppend [⟨3,274212240871,0,2192281010978,[(2, 188922132),(1, 188922132)],[3,7,11,15,23,31,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,274212240871,-1641872846850,2192281010978,[(1, 3419387168295)],[5,7,13,15,23,31,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,274117779805,0,2191997627780,[(5, 283383198),(3, 283383198)],[7,15,23,31,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,274212240871,-1641872846850,2192281010978,[(1, 6307345201493)],[9,11,13,15,31,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,274117779805,0,2191997627780,[(9, 283383198),(3, 6307439662559)],[11,15,31,63,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,274117779805,-1641872846850,2191997627780,[(9, 3419481629361),(5, 283383198)],[13,15,31,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,274023318739,0,2191619783516,[(13, 377844264),(11, 377844264),(7, 377844264)],[15,31,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,274023318739,0,2191619783516,[(7, 377844264)],[23,31,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,273928857673,0,2191147478186,[(23, 472305330),(15, 472305330)],[31,63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,273834396607,0,2190580711790,[(31, 566766396)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,273739935541,0,2189919484328,[(63, 661227462)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(127, 2189919484328)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127]⟩
def initial : Sparse.Cells := [(14, 11, 1120634384041),(13, 11, -22968479943567),(12, 11, -22975753445649),(11, 11, -22981987876005),(10, 3, -13460602118400),(9, 8, -9526581116235),(8, 2, -1392148853583),(7, 3, 2040534940728),(6, 1, -961977916472),(5, 3, -13461735651192),(4, 1, -3849935949670),(3, 2, -11254522697966),(2, 1, -5627450271115),(1, 1, -7269323117965),(0, 1, -7269417579031)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,21,[]⟩,⟨5,19,[]⟩]
def batchB003 : List Choice := [⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R06604

namespace NOTTKernel.R06604
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06604
