import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015005158794,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[16672398660000000,1,0],[16672398660000000,1,1],[16672398660000000,1,2],[16672398660000000,1,3],[16672398660000000,1,4],[16672398660000000,1,5],[16672398660000000,1,6],[16672398660000000,1,7],[16672398660000000,1,8]]⟩
def wire : List Int := (([9,1,-41022182819945,18,0,0,0,5015005158794,0,0,1,1,1,5013337918928,0,1,0,1667239866,2,1,1,5013337918928,0,1,0,1667239866,3,2,1,5011670679062,0,2,2,3334479732,1,3334479732,5,2,1,5011670679062,0,1,1,3334479732,7,3,1,5010003439196] ++ [0,2,5,5001719598,3,5001719598,11,3,1,5010003439196,0,1,3,5001719598,15,4,1,5008336199330,0,2,11,6668959464,7,6668959464,21,3,1,5010003439196,0,1,5,5001719598,23,4,1,5008336199330,0,2,21,6668959464,7,6668959464,31,5,1,5006668959464,0,2]) ++ ([23,8336199330,15,8336199330,47,5,1,5006668959464,0,1,15,8336199330,63,6,1,5005001719598,0,2,47,10003439196,31,10003439196,95,6,1,5001719598,0,1,31,30010003439196,127,7,1,3334479732,0,2,95,11670679062,63,35011670679062,191,7,1,10003334479732,0,1,63,-34988329320938] ++ [255,8,1,5001667239866,0,2,191,40013337918928,127,-39986662081072,511,9,1,0,0,1,255,45015005158794]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,511],18,511,-41022182819945,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5015005158794,0,35075025793970,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,511]⟩] [⟨1,5013337918928,0,35073358554104,[(0, 1667239866)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,5013337918928,0,35073358554104,[(0, 1667239866)],[2,3,7,11,15,23,31,47,63,95,127,191,255,511]⟩] [⟨3,5011670679062,0,35070024074372,[(2, 3334479732),(1, 3334479732)],[3,7,11,15,23,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5011670679062,0,35070024074372,[(1, 3334479732)],[5,7,15,21,23,31,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5010003439196,0,35065022354774,[(5, 5001719598),(3, 5001719598)],[7,15,23,31,47,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5010003439196,0,35065022354774,[(3, 5001719598)],[11,15,31,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5008336199330,0,35058353395310,[(11, 6668959464),(7, 6668959464)],[15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5010003439196,0,35065022354774,[(5, 5001719598)],[21,23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5008336199330,0,35058353395310,[(21, 6668959464),(7, 6668959464)],[23,31,63,95,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5006668959464,0,35050017195980,[(23, 8336199330),(15, 8336199330)],[31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5006668959464,0,40050017195980,[(15, 8336199330)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5005001719598,0,40040013756784,[(47, 10003439196),(31, 10003439196)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5001719598,0,5040013756784,[(31, 30010003439196)],[95,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3334479732,0,5028343077722,[(95, 11670679062),(63, 35011670679062)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,10003334479732,0,85028343077722,[(63, -34988329320938)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,5001667239866,0,45015005158794,[(191, 40013337918928),(127, -39986662081072)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 45015005158794)],[511]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(17, 37, 59955190038925),(16, 37, -1605600000836453),(15, 14, -1063657001451758),(14, 23, -182436502385031),(13, 9, -98884537044831),(12, 14, -573820390958626),(11, 5, -204985871109775),(10, 9, -368974567997595),(9, 4, -164022041685140),(8, 1, -41012179380749),(7, 5, -205027552106425),(6, 2, -82024358761498),(5, 3, -123036538142247),(4, 1, -41017181100347),(3, 2, -82034362200694),(2, 1, -41020515580079),(1, 1, -41020515580079),(0, 1, -41022182819945)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩]
def batchB012 : List Choice := [⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R07279

namespace NOTTKernel.R07279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07279
