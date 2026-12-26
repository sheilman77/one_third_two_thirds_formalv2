import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003438082592,[],[[360223924885500000,0,2,3],[317640464504500000,0,3,4],[299907150739500000,0,4,5],[11114229935250000000,25,6,20,157],[4911546560000000,1,0],[4911546560000000,1,1],[4911546560000000,1,2],[4911546560000000,1,3],[4911546560000000,1,4],[4911546560000000,1,5],[4911546560000000,1,6]]⟩
def wire : List Int := (([7,4,-5026185861943,20,0,0,0,225722681297,0,0,1,1,1,225231526641,0,1,0,491154656,2,1,1,225231526641,0,1,0,491154656,3,2,1,224740371985,0,2,2,982309312,1,982309312,5,2,1,224740371985,0,1,1,982309312,7,3,1,224249217329] ++ [0,2,5,1473463968,3,1473463968,9,2,1,224740371985,0,1,1,3603221558167,11,3,1,224249217329,0,2,9,1473463968,3,3603712712823,13,3,1,224249217329,0,2,9,1473463968,5,1473463968,15,4,1,223758062673,0,3,13,1964618624,11,1964618624,7,1964618624,19,3]) ++ ([1,224249217329,0,1,3,3177878109013,23,4,1,223758062673,0,2,19,1964618624,7,3178369263669,27,4,1,223758062673,0,2,19,3604203867479,11,1964618624,31,5,1,223266908017,0,3,27,2455773280,23,2455773280,15,2455773280,39,4,1,223758062673,0,1,7,3001036126019,47,5] ++ [1,223266908017,0,2,39,2455773280,15,3001527280675,55,5,1,223266908017,0,2,39,3178860418325,23,2455773280,63,6,1,222775753361,0,3,55,2946927936,47,2946927936,31,2946927936,119,6,1,491154656,0,1,55,1336654520166,127,7,1,0,0,2,119,3438082592,63,1559430273527]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127],20,127,-5026185861943,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,225722681297,0,1569744521303,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127]⟩] [⟨1,225231526641,0,1569253366647,[(0, 491154656)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,225231526641,0,1569253366647,[(0, 491154656)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] [⟨3,224740371985,0,1568271057335,[(2, 982309312),(1, 982309312)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,224740371985,0,1568271057335,[(1, 982309312)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,224249217329,0,1566797593367,[(5, 1473463968),(3, 1473463968)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,224740371985,0,1568271057335,[(1, 3603221558167)],[9,11,13,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,224249217329,0,1566797593367,[(9, 1473463968),(3, 3603712712823)],[11,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,224249217329,0,1566797593367,[(9, 1473463968),(5, 1473463968)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,223758062673,0,1564832974743,[(13, 1964618624),(11, 1964618624),(7, 1964618624)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,224249217329,0,1344512994662,[(3, 3177878109013)],[19,23,27,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,223758062673,0,1342548376038,[(19, 1964618624),(7, 3178369263669)],[23,31,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,223758062673,0,1564832974743,[(19, 3604203867479),(11, 1964618624)],[27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,223266908017,0,1562377201463,[(27, 2455773280),(23, 2455773280),(15, 2455773280)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,223758062673,0,1564832974743,[(7, 3001036126019)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,223266908017,0,1562377201463,[(39, 2455773280),(15, 3001527280675)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,223266908017,0,1340092602758,[(39, 3178860418325),(23, 2455773280)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,222775753361,0,1559430273527,[(55, 2946927936),(47, 2946927936),(31, 2946927936)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨18,491154656,0,3438082592,[(55, 1336654520166)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,0,0,0,[(119, 3438082592),(63, 1559430273527)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(19, 45, 13552495578425),(18, 8, 4951139507049),(17, 37, -49125068709859),(16, 8, -5742096654279),(15, 11, -7808260386368),(14, 3, -6066608423964),(13, 18, -35683748002844),(12, 5, -742366042550),(11, 5, -9224348351690),(10, 2, -3693668577924),(9, 8, -25761237527644),(8, 2, -6444238619159),(7, 3, -4262999055456),(6, 1, -1422473149120),(5, 3, -15069716802021),(4, 1, -5024712397975),(3, 2, -10049424795950),(2, 1, -5025694707287),(1, 1, -5025694707287),(0, 1, -5026185861943)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,82,[]⟩]
def batchB001 : List Choice := [⟨2,40,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,39,[]⟩,⟨7,13,[]⟩,⟨9,9,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,2,[]⟩,⟨23,2,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB016 : List Choice := [⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB016))
end NOTTKernel.R00690

namespace NOTTKernel.R00690
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00690
