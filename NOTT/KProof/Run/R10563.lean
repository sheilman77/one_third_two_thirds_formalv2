import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065567859855,[],[[14469195298310000,7,4,5],[42765402350840000,7,5,6],[21464661000240000000,1,7],[2138270117542000000000,5,6,7],[81959824820000000,1,0],[81959824820000000,1,1],[81959824820000000,1,2],[81959824820000000,1,3],[81959824820000000,1,4],[81959824820000000,1,5],[81959824820000000,1,6]]⟩
def wire : List Int := (([8,7,-17600862017366,17,0,0,0,2203837977396,0,0,1,1,0,2195641994914,0,1,0,8195982482,2,1,0,2195641994914,0,1,0,8195982482,3,2,1,2187446012432,0,2,2,16391964964,1,16391964964,5,2,1,2187446012432,0,1,1,16391964964,7,3,1,5380454222923] ++ [0,2,5,-9579024631473,3,-9579024631473,15,4,1,5731890089581,0,1,7,-1405743466632,31,5,1,3917142728129,0,1,15,9073736807260,47,5,1,1831139326416,0,1,15,19503753815825,63,6,1,16391964964,0,2,47,10888484168712,31,23404504578990,71,4,1,5372258240441,0,1,7,32783929928]) ++ ([79,5,1,5723694107099,0,2,71,-1757179333290,15,40979912410,95,6,1,3908946745647,0,2,79,10888484168712,31,49175894892,111,6,1,1822943343934,0,2,79,23404504578990,47,49175894892,127,7,1,8195982482,0,3,111,12703231530164,95,27305255342155,63,57371877374,223,7,1,3900750763165,0,1] ++ [95,57371877374,255,8,1,0,0,2,223,31206006105320,127,65567859856]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,223,255],17,255,-17600862017366,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2203837977396,0,19554997571108,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,2195641994914,0,19546801588626,[(0, 8195982482)],[1,3,5,7,15,31,47,63,71,79,95,111,127,223,255]⟩] [⟨2,2195641994914,0,19546801588626,[(0, 8195982482)],[2,3,7,15,31,47,63,71,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2187446012432,0,19530409623662,[(2, 16391964964),(1, 16391964964)],[3,7,15,31,47,63,71,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2187446012432,0,19530409623662,[(1, 16391964964)],[5,7,15,31,47,63,71,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5380454222923,0,29109434255135,[(5, -9579024631473),(3, -9579024631473)],[7,15,31,47,63,71,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5731890089581,0,30515177721767,[(7, -1405743466632)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3917142728129,0,23527444316220,[(15, 9073736807260)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,1831139326416,0,11011423905942,[(15, 19503753815825)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,16391964964,0,122939737230,[(47, 10888484168712),(31, 23404504578990)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5372258240441,0,34416124635720,[(7, 32783929928)],[71,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5723694107099,0,36173303969010,[(71, -1757179333290),(15, 40979912410)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3908946745647,0,27370823202011,[(79, 10888484168712),(31, 49175894892)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1822943343934,0,12768799390020,[(79, 23404504578990),(47, 49175894892)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,8195982482,0,65567859856,[(111, 12703231530164),(95, 27305255342155),(63, 57371877374)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,3900750763165,0,31206006105320,[(95, 57371877374)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 31206006105320),(127, 65567859856)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(16, 33, 271447744788108),(15, 9, -164666405570091),(14, 24, 153686466773775),(13, 9, -58796578979094),(12, 9, -165182752466457),(11, 6, -172199269081110),(10, 3, -81367544314395),(9, 6, 17245185104211),(8, 3, -27171865056600),(7, 3, -58461916082295),(6, 3, -85683126504075),(5, 3, -81465896104179),(4, 1, -17576274069920),(3, 2, -35152548139840),(2, 1, -17592666034884),(1, 1, -17592666034884),(0, 1, -17600862017366)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10563

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10563

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10563

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10563

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10563

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10563

namespace NOTTKernel.R10563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10563
